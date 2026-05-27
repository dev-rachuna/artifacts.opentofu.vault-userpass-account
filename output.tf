output "username" {
  value       = var.username
  description = "Nazwa użytkownika"
}

output "policy_name" {
  value       = vault_policy.kv_rw.name
  description = "Nazwa utworzonej polityki"
}

output "password" {
  value       = random_password.this.result
  description = "Wygenerowane hasło (sensitive)"
  sensitive   = true
}
