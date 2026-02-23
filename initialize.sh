#!/bin/bash
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 dev/prod"
    exit 1
fi

DIR="./workspace"
MODE="$1"
FILE=""

if [ "$MODE" == "prod" ]; then
    FILE="docker-compose.yml"

    sudo chmod -R g+w "$DIR/containers/secrets/vault"
    sudo chmod -R g+w "$DIR/containers/secrets/vault_unsealer"

    sudo chown root:root "$DIR/containers/logging/filebeat/filebeat.yml"
    sudo chmod go-w "$DIR/containers/logging/filebeat/filebeat.yml"

    /bin/bash "$DIR/containers/secrets/vault/vault_setup.sh" > /dev/null 2>&1
elif [ "$MODE" == "dev" ]; then
    FILE="docker-compose.dev.yml"
else
    echo "Error: Invalid argument '$MODE'. Please use 'dev' or 'prod'."
    exit 1
fi

make -C "$DIR" COMPOSE_PATH="$FILE" up
