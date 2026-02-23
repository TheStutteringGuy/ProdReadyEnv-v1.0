From hashicorp/vault:1.21

WORKDIR /vault

RUN apk add --no-cache jq

ENTRYPOINT ["/bin/sh", "/vault/unseal.sh"]