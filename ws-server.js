const http = require('http');
const WebSocket = require('ws');


const server = http.createServer((req, res) => {
  if (req.method === 'POST') {
    let body = '';
    req.on('data', chunk => body += chunk.toString());
    req.on('end', () => {
      broadcast({ type: 'insert', data: JSON.parse(body) });
      res.end('OK');
    });
  } else {
    res.end('Servidor WebSocket + HTTP está activo.');
  }
});

const wss = new WebSocket.Server({ server });

wss.on('connection', (ws) => {
  console.log('Cliente conectado al WebSocket');
  ws.send(JSON.stringify({ type: 'init', message: 'Conectado al WebSocket' }));
});

function broadcast(data) {
  const msg = JSON.stringify(data);
  wss.clients.forEach((client) => {
    if (client.readyState === WebSocket.OPEN) {
      client.send(msg);
    }
  });
}


server.listen(8081, () => {
  console.log('Servidor HTTP y WebSocket en http://localhost:8081');
});
