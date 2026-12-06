#!/bin/sh
set -e
echo "$XRAY_CONFIG" | sed "s/__PORT__/$PORT/g" > /etc/xray/config.json
exec xray run -c /etc/xray/config.json
