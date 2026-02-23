#!/bin/sh

# if ! command -v jq >/dev/null 2>&1; then
#     echo "Installing jq..."
#     apk add jq
# fi

sleep 5;

KEY_FILE="/vault/keys.json"

while true; do
    vault status > /dev/null 2>&1
    EXIT_CODE=$?
    
    if [ $EXIT_CODE -eq 0 ]; then
        echo "Vault is Initialized and Unsealed"
        exit 0  
    elif [ $EXIT_CODE -eq 2 ]; then
        echo "Vault is up but sealed"
        break
    fi

    echo "Vault unreachable or starting up... retrying in 2s"
    sleep 2
done

STATUS_JSON=$(vault status -format=json 2>/dev/null)

set -e

IS_INIT=$(echo "$STATUS_JSON" | jq -r '.initialized')
IS_SEALED=$(echo "$STATUS_JSON" | jq -r '.sealed')

if [ "$IS_INIT" = "false" ]; then
    echo "Vault is uninitialized. Initializing..."
    vault operator init -key-shares=1 -key-threshold=1 -format=json > "$KEY_FILE"
    echo "Keys saved to $KEY_FILE"
    IS_SEALED="true"
fi

if [ "$IS_SEALED" = "true" ]; then
    echo "Vault is sealed. Attempting to unseal..."
    
    if [ ! -f "$KEY_FILE" ]; then
        echo "[ERROR]: Missing $KEY_FILE"
        exit 1
    fi

    # Extract the first key from the array
    UNSEAL_KEY=$(jq -r '.unseal_keys_b64[0]' "$KEY_FILE")

    vault operator unseal "$UNSEAL_KEY"
    echo "Vault successfully unsealed."
fi

exit 0