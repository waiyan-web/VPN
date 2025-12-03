FROM debian:stable-slim

RUN apt update &&     apt install -y curl unzip &&     mkdir -p /app /etc/xray

RUN curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip &&     unzip xray.zip -d /usr/bin &&     rm xray.zip

COPY config.json /etc/xray/config.json
COPY entrypoint.sh /app/entrypoint.sh
COPY server.js /app/server.js
COPY package.json /app/package.json

RUN chmod +x /app/entrypoint.sh &&     chmod +x /usr/bin/xray

WORKDIR /app
RUN npm install

CMD ["/app/entrypoint.sh"]
