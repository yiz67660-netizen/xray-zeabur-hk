#!/bin/sh
export PORT=${PORT:-8080}
sed "s/\${PORT}/$PORT/g" /etc/xray/config.template.json > /etc/xray/config.json
exec /usr/local/bin/xray -c /etc/xray/config.json
