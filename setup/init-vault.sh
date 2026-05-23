#!/bin/bash
# Initialize and unseal Vault
export VAULT_ADDR="https://vault.example.com:8200"

echo "Initializing Vault..."
vault operator init -key-shares=5 -key-threshold=3 -format=json > /secure/vault-init.json

echo "Unsealing Vault..."
for i in 1 2 3; do
    KEY=$(jq -r ".unseal_keys_b64[$((i-1))]" /secure/vault-init.json)
    vault operator unseal "$KEY"
done

ROOT_TOKEN=$(jq -r '.root_token' /secure/vault-init.json)
export VAULT_TOKEN="$ROOT_TOKEN"
echo "Vault initialized. Root token saved to /secure/vault-init.json"
