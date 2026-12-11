#!/bin/sh
sed -e "s/__PORT__/${PORT:-8080}/" -e "s/__UUID__/${UUID}/" /usr/local/etc/config.json.tmpl > /tmp/config.json
exec /usr/local/bin/xray run -c /tmp/config.json
