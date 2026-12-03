const envKeys = ['NODE_ENV', 'ALLOW_UNVERIFIED_REGISTRATION', 'HOST', 'PORT'];
const originalEnv = Object.fromEntries(envKeys.map((key) => [key, process.env[key]]));

jest.mock('../../src/config/auth', () => ({
  loadAuthConfig: jest.fn().mockReturnValue({
    accessTokenSecret: 'test-secret',
    accessTokenLifetimeSeconds: 900,
    refreshSessionLifetimeDays: 30,
  }),
}));

jest.mock('../../src/database', () => ({
  DatabaseAccessError: class DatabaseAccessError extends Error {},
  withTransaction: jest.fn((operation) => operation({})),
}));

jest.mock('../../src/repositories/auth.repository', () => ({
  findIdentifierConflicts: jest.fn().mockResolvedValue([]),
  createUser: jest.fn().mockResolvedValue(1),
  createDefaultPreferences: jest.fn().mockResolvedValue(undefined),
  lockActiveUser: jest.fn().mockResolvedValue({
    id: 1,
    role: 'traveller',
    display_name: 'Test Person',
    email: 'person@example.com',
    phone_e164: null,
    account_status: 'active',
    activated_at: new Date(),
    verified_at: null,
  }),
  listActiveSessionsForUpdate: jest.fn().mockResolvedValue([]),
  revokeTokenFamily: jest.fn().mockResolvedValue(undefined),
  createRefreshSession: jest.fn().mockResolvedValue(1),
}));

jest.mock('../../src/services/password.service', () => ({
  hashPassword: jest.fn().mockResolvedValue('hashed-password'),
  comparePassword: jest.fn().mockResolvedValue(false),
}));

jest.mock('../../src/services/token.service', () => ({
  generateRefreshToken: jest.fn().mockReturnValue('refresh-token'),
  generateTokenFamilyId: jest.fn().mockReturnValue('family-id'),
  hashRefreshToken: jest.fn().mockReturnValue('hashed-refresh-token'),
  signAccessToken: jest.fn().mockReturnValue('access-token'),
  validateRefreshTokenFormat: jest.fn(),
}));

function loadAuthService(envOverrides = {}) {
  for (const key of envKeys) delete process.env[key];
  Object.assign(process.env, envOverrides);
  let authService;
  let authRepository;
  jest.isolateModules(() => {
    authService = require('../../src/services/auth.service');
    authRepository = require('../../src/repositories/auth.repository');
  });
  return { authService, authRepository };
}

function registrationInput(role) {
  return {
    role,
    displayName: role === 'traveller' ? 'Test Traveller' : 'Test Caretaker',
    email: `${role}@example.com`,
    mobile: null,
    password: 'calm river window garden',
    deviceLabel: 'Jest focused test',
  };
}

afterEach(() => {
  for (const key of envKeys) {
    if (originalEnv[key] === undefined) delete process.env[key];
    else process.env[key] = originalEnv[key];
  }
});

describe.each(['traveller', 'caretaker'])('%s registration', (role) => {
  test('rejects with 503 REGISTRATION_VERIFICATION_REQUIRED in production when the option is disabled', async () => {
    const { authService } = loadAuthService({ NODE_ENV: 'production', HOST: '0.0.0.0', PORT: '8080' });
    await expect(authService.register(registrationInput(role))).rejects.toMatchObject({
      statusCode: 503,
      code: 'REGISTRATION_VERIFICATION_REQUIRED',
    });
  });

  test('rejects with 503 REGISTRATION_VERIFICATION_REQUIRED in production when the option is explicitly false', async () => {
    const { authService } = loadAuthService({
      NODE_ENV: 'production', HOST: '0.0.0.0', PORT: '8080', ALLOW_UNVERIFIED_REGISTRATION: 'false',
    });
    await expect(authService.register(registrationInput(role))).rejects.toMatchObject({
      statusCode: 503,
      code: 'REGISTRATION_VERIFICATION_REQUIRED',
    });
  });

  test('completes registration in production when the option is explicitly enabled', async () => {
    const { authService, authRepository } = loadAuthService({
      NODE_ENV: 'production', HOST: '0.0.0.0', PORT: '8080', ALLOW_UNVERIFIED_REGISTRATION: 'true',
    });
    const response = await authService.register(registrationInput(role));
    expect(response.tokenType).toBe('Bearer');
    expect(response.accessToken).toBe('access-token');
    expect(response.user.contactVerified).toBe(false);
    expect(response.user.verifiedAt).toBeNull();
    expect(authRepository.createUser).toHaveBeenCalled();
  });

  test('completes registration unaffected in development regardless of the option', async () => {
    const { authService } = loadAuthService({ NODE_ENV: 'development' });
    const response = await authService.register(registrationInput(role));
    expect(response.tokenType).toBe('Bearer');
    expect(response.user.contactVerified).toBe(false);
  });
});

test('fails fast on an invalid ALLOW_UNVERIFIED_REGISTRATION value', () => {
  expect(() => loadAuthService({ ALLOW_UNVERIFIED_REGISTRATION: 'yes' }))
    .toThrow('Invalid ALLOW_UNVERIFIED_REGISTRATION');
});
