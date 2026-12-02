const http = require("node:http");

const port = Number(process.env.PORT) || 3000;
const server = http.createServer((request, response) => {
  response.writeHead(200, { "Content-Type": "text/html; charset=utf-8" });
  response.end("<h1>Hello world!</h1>");
});

server.listen(port, "0.0.0.0", () => {
  console.log(`Node.js app listening on port ${port}`);
});
