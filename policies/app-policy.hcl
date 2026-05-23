# Application read-only policy
path "secret/data/myapp/*" {
  capabilities = ["read", "list"]
}

path "database/creds/myapp-role" {
  capabilities = ["read"]
}

path "pki/issue/myapp" {
  capabilities = ["create", "update"]
}
