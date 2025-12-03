#!/bin/bash

sed -i "s/REPLACE_UUID/$UUID/g" /etc/xray/config.json
sed -i "s#REPLACE_WSPATH#$WS_PATH#g" /etc/xray/config.json

xray -config /etc/xray/config.json &

node server.js
