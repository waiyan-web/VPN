import http from "http";
import { createProxyServer } from "http-proxy";

const PORT = process.env.PORT || 3000;

const proxy = createProxyServer({
  target: "http://127.0.0.1:3001",
  ws: true
});

const server = http.createServer((req, res) => {
  proxy.web(req, res);
});

server.on("upgrade", (req, socket, head) => {
  proxy.ws(req, socket, head);
});

server.listen(PORT, () => {
  console.log("V2Ray WS running on port", PORT);
});
