#!/bin/bash
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 fdown/prune dev/prod"
    exit 1
fi

ARG="$1"

DIR="./workspace"
MODE="$2"
FILE=""

if [[ "$ARG" != "prune" && "$ARG" != "fdown" ]]; then
    echo "Error: Invalid argument '$ARG'. Please use 'fdown' or 'prune'"
    exit 1
fi

if [ "$MODE" == "prod" ]; then
    FILE="docker-compose.yml"

    make -C "$DIR" COMPOSE_PATH="$FILE" $ARG

    sudo rm -rf "$DIR/containers/secrets/vault/config/tls/"*
    sudo rm -rf "$DIR/containers/secrets/vault/data/"*

    sudo rm -rf "$DIR/containers/secrets/vault_unsealer/keys.json"*
    sudo rm -rf "$DIR/containers/secrets/vault_unsealer/file/"
    sudo rm -rf "$DIR/containers/secrets/vault_unsealer/logs/"
elif [ "$MODE" == "dev" ]; then
    FILE="docker-compose.dev.yml"

    make -C "$DIR" COMPOSE_PATH="$FILE" $ARG
else
    echo "Error: Invalid argument '$MODE'. Please use 'dev' or 'prod'"
    exit 1
fi
