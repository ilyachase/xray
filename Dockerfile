FROM ubuntu:24.04

RUN apt-get update && apt-get install -y wget unzip curl && \
    wget https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip Xray-linux-64.zip -d /usr/local/bin/ && \
    chmod +x /usr/local/bin/xray && \
    rm Xray-linux-64.zip

CMD ["xray", "run", "-c", "/usr/local/etc/xray/config.json"]
