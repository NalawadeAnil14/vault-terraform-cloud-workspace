data "vault_kv_secret_v2" "myapp_secret" {
  mount = "secret"
  name  = "myapp"
}

output "username" {
  value = data.vault_kv_secret_v2.myapp_secret.data["username"]
}

output "password" {
  value = data.vault_kv_secret_v2.myapp_secret.data["password"]
}
