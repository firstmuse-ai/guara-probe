FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates && \
    curl -L -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip && \
    unzip /tmp/x.zip -d /usr/local/bin xray geoip.dat geosite.dat && \
    chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY config.json.tmpl /usr/local/etc/config.json.tmpl
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
WORKDIR /app
CMD ["sh", "/entrypoint.sh"]
