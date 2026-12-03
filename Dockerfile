FROM node:24-bookworm-slim

WORKDIR /srv/backend
COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY backend/src ./src
COPY backend/resources ./resources
COPY backend/scripts ./scripts
COPY database/migrations /srv/database/migrations
COPY database/certs/railway-mysql-ca.pem /srv/database/certs/railway-mysql-ca.pem
# The one-off provisioner creates and removes the migration runner's admin file.
RUN chown node:node /srv/database
USER node

ENV NODE_ENV=production HOST=0.0.0.0
CMD ["node", "src/server.js"]
