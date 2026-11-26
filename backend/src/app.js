const express = require('express');
const { applySecurity } = require('./middleware/security.middleware');
const healthRoutes = require('./routes/health.routes');

const app = express();

applySecurity(app);
app.use(express.json({ limit: '100kb' }));
app.use('/api', healthRoutes);

module.exports = app;
