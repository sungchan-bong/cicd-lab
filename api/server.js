const http = require('http');
const { todos, left } = require('./todos');

const VERSION = process.env.APP_VERSION || 'dev';

const server = http.createServer((req, res) => {
  const send = (status, body) => {
    res.writeHead(status, { 'Content-Type': 'application/json; charset=utf-8' });
    res.end(JSON.stringify(body) + '\n');
  };
  if (req.url === '/healthz') return send(200, { ok: true, version: VERSION });
  if (req.url === '/todos') return send(200, { left: left(todos), items: todos });
  send(404, { error: 'not found' });
});

server.listen(8080, () => console.log(`started ${VERSION}`));
process.on('SIGTERM', () => { server.close(() => process.exit(0)); server.closeIdleConnections(); });
