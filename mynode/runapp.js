var http = require('http');

http.createServer(function (req, res) {
  res.setHeader('Content-Type', 'text/plain');
  res.end("Welcome to Kubernetes~! by Leo." + "\n");
}).listen(8000);

