FROM alpine:3.20

RUN apk add --no-cache curl unzip ca-certificates tzdata && \
    curl -fsSL -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    cd /opt && unzip -oq /tmp/x.zip && chmod +x /opt/xray && \
    rm -f /tmp/x.zip

COPY entry.sh /entry.sh
RUN chmod +x /entry.sh

ENV PORT=8080
EXPOSE 8080

CMD ["/entry.sh"]
