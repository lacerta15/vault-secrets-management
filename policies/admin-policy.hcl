# Admin policy — full access except root
path "*" {
  capabilities = ["create", "read", "update", "delete", "list", "sudo"]
}

path "auth/token/lookup-self" {
  capabilities = ["read"]
}
