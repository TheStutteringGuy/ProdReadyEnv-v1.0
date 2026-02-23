#!/bin/bash

echo "=== Setting TLS Certificates ==="
DIR=$(dirname $0)

echo $DIR

mkdir -p "$DIR/config/tls"

openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout $DIR/config/tls/private.key \
    -out $DIR/config/tls/certificate.crt \
    -config $DIR/req.conf

sudo chmod a+r $DIR/config/tls/certificate.crt  
sudo chmod a+r $DIR/config/tls/private.key