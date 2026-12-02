#!/bin/sh
# Render 免费 Web 服务里跑 Xray：VLESS over WebSocket
# 环境变量：
#   UUID  固定 UUID（不设则每次启动随机）
#   PORT  Render 注入的监听端口（默认 8080）
#   WSPATH WebSocket 路径（默认 /ray）
set -e

UUID=${UUID:-$(cat /proc/sys/kernel/random/uuid)}
PORT=${PORT:-8080}
WSPATH=${WSPATH:-/ray}

cat > /etc/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": ${PORT},
      "protocol": "vless",
      "settings": {
        "clients": [ { "id": "${UUID}" } ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "${WSPATH}" }
      }
    }
  ],
  "outbounds": [ { "protocol": "freedom" } ]
}
EOF

echo "=============================================="
echo " UUID   = ${UUID}"
echo " PORT   = ${PORT}"
echo " WSPATH = ${WSPATH}"
echo " HOST   = ${RENDER_EXTERNAL_HOSTNAME:-<unknown>}"
echo "=============================================="
echo "客户端(Clash/mihomo)节点写法："
echo "  server: ${RENDER_EXTERNAL_HOSTNAME:-<host>}"
echo "  port: 443 / tls: true / network: ws / ws-path: ${WSPATH}"
echo "  uuid: ${UUID}"
echo "=============================================="

exec /opt/xray run -c /etc/config.json
