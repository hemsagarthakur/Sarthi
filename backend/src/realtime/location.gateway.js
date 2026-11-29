const { Server } = require('socket.io');
const authRepository = require('../repositories/auth.repository');
const locationService = require('../services/location.service');
const { verifyAccessToken } = require('../services/token.service');

function authenticate(socket, next) {
  Promise.resolve().then(async () => {
    const token = socket.handshake.auth?.token;
    if (typeof token !== 'string') throw new Error('unauthorized');
    const payload = verifyAccessToken(token);
    const session = await authRepository.findActiveSessionUser(payload.sid, payload.sub);
    if (!session || session.role !== payload.role) throw new Error('unauthorized');
    socket.data.auth = {
      userId: String(session.user_id), role: session.role,
      sessionId: String(session.session_id), expiresAt: payload.exp * 1000,
    };
    next();
  }).catch(() => next(new Error('unauthorized')));
}

async function sessionIsActive(socket) {
  const auth = socket.data.auth;
  if (!auth || Date.now() >= auth.expiresAt) return false;
  const session = await authRepository.findActiveSessionUser(auth.sessionId, auth.userId);
  return Boolean(session && session.role === auth.role);
}

function locationInput(value) {
  if (!value || typeof value !== 'object') return null;
  const { journeyId, latitude, longitude, accuracyMetres, observedAt } = value;
  if (typeof journeyId !== 'string' || !/^[1-9]\d*$/.test(journeyId) ||
      typeof latitude !== 'number' || latitude < -90 || latitude > 90 ||
      typeof longitude !== 'number' || longitude < -180 || longitude > 180 ||
      typeof accuracyMetres !== 'number' || accuracyMetres < 0 ||
      typeof observedAt !== 'string' || !Number.isFinite(Date.parse(observedAt))) return null;
  return { journeyId, latitude, longitude, accuracyMetres, observedAt };
}

async function distribute(io, location) {
  const sockets = await io.fetchSockets();
  await Promise.all(sockets.map(async (socket) => {
    if (socket.data.auth?.role !== 'caretaker' || !socket.data.travellerId) return;
    if (!await sessionIsActive(socket)) {
      socket.emit('session:expired');
      socket.disconnect(true);
      return;
    }
    const scope = await locationService.authorized(socket.data.auth, socket.data.travellerId);
    if (scope?.journeyId === location.journeyId) socket.emit('location:update', location);
    else if (!scope) {
      socket.data.travellerId = null;
      socket.emit('location:revoked');
    }
  }));
}

async function revalidateSubscriptions(io) {
  const sockets = await io.fetchSockets();
  await Promise.all(sockets.map(async (socket) => {
    if (!await sessionIsActive(socket)) {
      socket.emit('session:expired');
      socket.disconnect(true);
      return;
    }
    if (socket.data.auth?.role !== 'caretaker' || !socket.data.travellerId) return;
    const scope = await locationService.authorized(socket.data.auth, socket.data.travellerId);
    if (!scope) {
      socket.data.travellerId = null;
      socket.emit('location:revoked');
    }
  }));
}

function attachRealtime(httpServer, corsOrigins = []) {
  const io = new Server(httpServer, {
    cors: { origin: corsOrigins.length === 0 ? false : corsOrigins, credentials: false },
    transports: ['websocket'], maxHttpBufferSize: 16 * 1024,
  });
  io.use(authenticate);
  const authorizationTimer = setInterval(() => {
    revalidateSubscriptions(io).catch(() => {});
  }, 1000);
  authorizationTimer.unref();
  io.engine.once('close', () => clearInterval(authorizationTimer));
  io.on('connection', (socket) => {
    socket.on('location:subscribe', async (value, acknowledge = () => {}) => {
      try {
        if (!await sessionIsActive(socket)) throw new Error('unauthorized');
        const travellerId = value?.travellerId;
        if (socket.data.auth.role !== 'caretaker' || typeof travellerId !== 'string' || !/^[1-9]\d*$/.test(travellerId)) throw new Error('forbidden');
        const scope = await locationService.current(socket.data.auth, travellerId);
        socket.data.travellerId = travellerId;
        acknowledge({ success: true, ...scope });
      } catch { acknowledge({ success: false, code: 'LOCATION_ACCESS_FORBIDDEN' }); }
    });
    socket.on('location:update', async (value, acknowledge = () => {}) => {
      try {
        if (!await sessionIsActive(socket)) throw new Error('unauthorized');
        const input = locationInput(value);
        if (!input) throw new Error('invalid');
        const location = await locationService.submit(
          socket.data.auth, input.journeyId, input,
        );
        acknowledge({ success: true });
        await distribute(io, location);
      } catch { acknowledge({ success: false, code: 'LOCATION_UPDATE_REJECTED' }); }
    });
  });
  return io;
}

module.exports = { attachRealtime };
