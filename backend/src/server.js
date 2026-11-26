const app = require('./app');

const port = 3000;
const host = '127.0.0.1';

const server = app.listen(port, host);

server.on('listening', () => {
  console.log(`Sarthi API listening at http://localhost:${port}`);
});

server.on('error', (error) => {
  if (error.code === 'EADDRINUSE') {
    console.error(`Sarthi API could not start: port ${port} is already in use.`);
  } else {
    console.error(`Sarthi API could not start: ${error.message}`);
  }
  process.exitCode = 1;
});
