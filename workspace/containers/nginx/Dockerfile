FROM node:lts-alpine AS builder
WORKDIR /app

COPY frontend/package*.json ./
RUN npm install

COPY frontend/ .
RUN npm run build

###############################################################
FROM debian:bookworm-slim

SHELL ["/bin/bash", "-c"]
RUN apt update -y && apt upgrade -y \
    && apt install -y nginx openssl curl \
    && rm -rf /etc/nginx/conf.d/*

WORKDIR /data
RUN mkdir my_crt/

COPY --from=builder /app/dist /var/www/html

COPY ./containers/nginx/conf/nginx.conf /etc/nginx/nginx.conf
COPY ./containers/nginx/conf.d/servers.conf /etc/nginx/conf.d/default.conf
COPY ./containers/nginx/conf/proxy_params /etc/nginx/proxy_params
COPY ./containers/nginx/conf/proxy_added_params /etc/nginx/proxy_added_params
COPY ./containers/nginx/conf/req.conf ./req.conf

RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout ./my_crt/ssl.key \
    -out ./my_crt/ssl.crt \
    -config ./req.conf

WORKDIR /var/www/html

CMD ["nginx", "-g", "daemon off;"]
