FROM alpine:3.19 AS dl
RUN apk add --no-cache curl unzip
RUN curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v25.12.1/Xray-linux-64.zip && unzip -q /tmp/xray.zip -d /tmp/xray-pkg
FROM alpine:3.19
RUN apk add --no-cache ca-certificates
COPY --from=dl /tmp/xray-pkg/xray /usr/local/bin/xray
COPY config.template.json /etc/xray/config.template.json
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
