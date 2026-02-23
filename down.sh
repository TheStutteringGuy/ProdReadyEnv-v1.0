#!/bin/bash
set -e

if [ -z "$1" ]; then
    echo "Usage: $0 dev/prod"
    exit 1
fi

DIR="./workspace"
MODE="$1"
FILE=""

if [ "$MODE" == "dev" ]; then
    FILE="docker-compose.dev.yml"

elif [ "$MODE" == "prod" ]; then
    FILE="docker-compose.yml"
else
    echo "Error: Invalid argument '$MODE'. Please use 'dev' or 'prod'."
    exit 1
fi

make -C "$DIR" COMPOSE_PATH="$FILE" down
