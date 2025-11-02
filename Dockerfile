FROM alpine:latest

RUN apk add --no-cache curl unzip

WORKDIR /xray

RUN curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
    && unzip xray.zip \
    && rm xray.zip

COPY config.json /xray/config.json

EXPOSE 80

CMD ["/xray/xray", "-c", "/xray/config.json"]
