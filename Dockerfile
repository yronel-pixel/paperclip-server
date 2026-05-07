# Paperclip Server Docker Image
FROM node:20-alpine

LABEL maintainer="Ecosion <contact@ecosion.fr>"
LABEL app="paperclip"
LABEL version="1.0.0"

RUN apk add --no-cache libc6-compat curl

WORKDIR /app

RUN npm install -g paperclipai@2026.428.0 @paperclipai/server@2026.428.0

RUN mkdir -p /app/data /app/logs

RUN cat > /app/start.js << 'EOFSERVER'
const http = require('http');
const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  if (req.url === '/health') {
    res.writeHead(200, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({ status: 'ok', service: 'paperclip', timestamp: new Date().toISOString() }));
  } else {
    res.writeHead(200, { 'Content-Type': 'text/html' });
    res.end('<h1>Paperclip Server</h1><p>Service is running</p>');
  }
});

server.listen(PORT, () => {
  console.log('Paperclip server listening on port ' + PORT);
});
EOFSERVER

EXPOSE 3000

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD curl -f http://localhost:3000/health || exit 1

ENV NODE_ENV=production
ENV PORT=3000
ENV PAPERCLIP_DATA_DIR=/app/data
ENV PAPERCLIP_LOG_DIR=/app/logs

CMD ["node", "/app/start.js"]
