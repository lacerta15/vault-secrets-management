#!/bin/bash
export VAULT_ADDR="https://vault.example.com:8200"

# KV secrets engine
vault secrets enable -path=secret kv-v2

# Database secrets engine
vault secrets enable database
vault write database/config/postgresql     plugin_name=postgresql-database-plugin     connection_url="postgresql://{{username}}:{{password}}@postgres:5432/mydb?sslmode=disable"     allowed_roles="myapp-role"     username="vault"     password="vaultpassword"

# PKI secrets engine
vault secrets enable pki
vault secrets tune -max-lease-ttl=87600h pki

# Enable Kubernetes auth
vault auth enable kubernetes
echo "Secret engines enabled successfully."
