const fs = require('node:fs');
const path = require('node:path');
const { X509Certificate } = require('node:crypto');
const { execFileSync } = require('node:child_process');
const mysql = require('mysql2/promise');

const projectId = '89f3afbc-e120-4071-a29c-356e721ebaf6';
const caFingerprint = 'F7:A9:0A:11:18:16:3A:6B:38:0B:B5:6A:CF:A7:CE:1D:1B:26:7A:C1:6D:E8:E3:E3:90:2C:1A:D2:7E:52:81:97';

function config(environment = process.env) {
  if (environment.RAILWAY_PROJECT_ID !== projectId ||
      environment.RAILWAY_ENVIRONMENT_NAME !== 'production' ||
      environment.SARTHI_PROVISION_CONFIRM !== 'cooperative-gentleness/production') {
    throw new Error('Provisioning requires the explicitly confirmed Railway production project.');
  }
  const url = new URL(environment.DATABASE_URL);
  if (url.protocol !== 'mysql:' || !url.hostname.endsWith('.railway.internal') ||
      decodeURIComponent(url.username) !== 'root') {
    throw new Error('Provisioning requires the private Railway root connection.');
  }
  for (const key of ['SARTHI_NEW_ROOT_PASSWORD', 'SARTHI_RUNTIME_PASSWORD']) {
    if (!/^[A-Za-z0-9_-]{32,128}$/.test(environment[key] || '')) {
      throw new Error(`${key} must contain 32–128 random letters, digits, underscores or hyphens.`);
    }
  }
  if (environment.SARTHI_NEW_ROOT_PASSWORD === environment.SARTHI_RUNTIME_PASSWORD ||
      environment.SARTHI_RUNTIME_PASSWORD === decodeURIComponent(url.password)) {
    throw new Error('Root and runtime secrets must be distinct.');
  }
  const ca = fs.readFileSync(path.resolve(__dirname, '../../database/certs/railway-mysql-ca.pem'), 'utf8');
  if (new X509Certificate(ca).fingerprint256 !== caFingerprint) {
    throw new Error('The CA differs from the authenticated deployment checkpoint.');
  }
  return {
    host: url.hostname,
    port: Number(url.port || 3306),
    user: 'root',
    password: decodeURIComponent(url.password),
    connectTimeout: 15000,
    ssl: { ca, rejectUnauthorized: true, verifyIdentity: false },
  };
}

async function main() {
  const settings = config();
  const nextRoot = process.env.SARTHI_NEW_ROOT_PASSWORD;
  const runtimePassword = process.env.SARTHI_RUNTIME_PASSWORD;
  const adminFile = path.resolve(__dirname, '../../database/.env.admin');
  // Refuse to replace any pre-existing configuration, even inside a container.
  if (fs.existsSync(adminFile)) throw new Error('An admin configuration already exists; refusing to overwrite it.');
  let admin;
  let wroteAdminFile = false;
  try {
    try {
      admin = await mysql.createConnection(settings);
    } catch (error) {
      if (error.code !== 'ER_ACCESS_DENIED_ERROR') throw error;
      admin = await mysql.createConnection({ ...settings, password: nextRoot });
    }
    const [roots] = await admin.query("SELECT Host FROM mysql.user WHERE User = 'root'");
    const [runtimeAccounts] = await admin.query("SELECT Host FROM mysql.user WHERE User = 'sarthi_app'");
    if (!roots.some((row) => row.Host === '%') ||
        roots.some((row) => !['%', 'localhost'].includes(row.Host)) ||
        runtimeAccounts.some((row) => row.Host !== '%')) {
      throw new Error('Unexpected root/runtime account inventory; review before changing accounts.');
    }
    console.log(`Account inventory checked: ${roots.length} root accounts; ${runtimeAccounts.length} runtime accounts.`);
    for (const row of roots) {
      await admin.query('ALTER USER ?@? IDENTIFIED BY ?', ['root', row.Host, nextRoot]);
    }
    await admin.end();
    admin = await mysql.createConnection({ ...settings, password: nextRoot });
    console.log('ROOT_ROTATION_VERIFIED: fresh authenticated private TLS login passed.');
    console.log('ACTION_REQUIRED: synchronize MySQL MYSQL_ROOT_PASSWORD to the new root secret after this job.');
    await admin.query('SET PERSIST require_secure_transport = ON');
    await admin.query('CREATE DATABASE IF NOT EXISTS sarthi CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci');
    if (runtimeAccounts.length === 0) {
      await admin.query("CREATE USER 'sarthi_app'@'%' IDENTIFIED BY ? REQUIRE SSL", [runtimePassword]);
      await admin.query("GRANT SELECT, INSERT, UPDATE, DELETE ON sarthi.* TO 'sarthi_app'@'%'");
    }
    const [account] = await admin.query("SELECT ssl_type FROM mysql.user WHERE User = 'sarthi_app' AND Host = '%'");
    if (account.length !== 1 || account[0].ssl_type !== 'ANY') {
      throw new Error('Runtime account must require SSL; existing accounts are not silently modified.');
    }
    const runtime = await mysql.createConnection({ ...settings, user: 'sarthi_app', password: runtimePassword, database: 'sarthi' });
    try {
      const [cipher] = await runtime.query("SHOW STATUS LIKE 'Ssl_cipher'");
      if (!cipher[0]?.Value) throw new Error('Runtime TLS cipher missing.');
      console.log(`Restricted runtime login: PASS; TLS cipher: ${cipher[0].Value}`);
    } finally {
      await runtime.end();
    }
    const values = {
      DB_ADMIN_HOST: settings.host,
      DB_ADMIN_PORT: settings.port,
      DB_ADMIN_USER: 'root',
      DB_ADMIN_PASSWORD: nextRoot,
      DB_ADMIN_SSL_MODE: 'verify_ca',
      DB_ADMIN_SSL_CA_BASE64: Buffer.from(settings.ssl.ca).toString('base64'),
      DB_RUNTIME_USER: 'sarthi_app',
      DB_RUNTIME_HOST: '%',
    };
    fs.writeFileSync(adminFile, Object.entries(values).map(([key, value]) => `${key}=${value}`).join('\n') + '\n', { flag: 'wx', mode: 0o600 });
    wroteAdminFile = true;
    for (const command of ['status', 'apply', 'verify']) {
      execFileSync(process.execPath, [path.join(__dirname, 'migrate-database.js'), command], { stdio: 'inherit' });
    }
    const [transport] = await admin.query('SELECT @@global.require_secure_transport AS secure_transport');
    if (Number(transport[0].secure_transport) !== 1) throw new Error('Secure transport enforcement missing.');
    console.log('HOSTED_PROVISIONING_VERIFIED: secure transport, runtime login and existing migration verification passed.');
  } finally {
    if (wroteAdminFile) fs.unlinkSync(adminFile);
    if (admin) await admin.end();
  }
}

if (require.main === module) {
  main().catch((error) => {
    // Driver errors can include SQL containing secrets. Only print a safe code.
    console.error('Hosted provisioning failed:', error.code || 'CHECK_CONFIGURATION_OR_VERIFICATION');
    process.exitCode = 1;
  });
}

module.exports = { config };
