variable "username" {
  type        = string
  description = "Vault userpass username"

  validation {
    condition     = can(regex("^[a-z0-9_-]+$", var.username))
    error_message = "Username can contain only lowercase letters, digits, hyphens, and underscores"
  }
}

variable "policies" {
  type        = list(string)
  description = "Vault policies to assign in addition to the generated user KV policy"
  default     = []
}

variable "userpass_mount" {
  type        = string
  description = "Userpass auth mount path without the auth/ prefix"
  default     = "userpass"

  validation {
    condition     = var.userpass_mount != "" && var.userpass_mount == trim(var.userpass_mount, "/")
    error_message = "userpass_mount cannot be empty or start/end with a slash"
  }
}

variable "manage_userpass_auth_backend" {
  type        = bool
  description = "Whether this module should create the userpass auth backend. Set true in only one module instance."
  default     = true
}

variable "password_length" {
  type        = number
  description = "Generated password length"
  default     = 24
}

variable "policy_name" {
  type        = string
  description = "Generated RW policy name. {{username}} is replaced with username."
  default     = "users-{{username}}"
}

variable "user_kv_mount" {
  type        = string
  description = "KV v2 mount containing user secret namespaces"
  default     = "users"
}

variable "default_password_kv_path" {
  type        = string
  description = "KV path where the generated initial password is stored"
}

variable "store_password_in_kv" {
  type        = bool
  description = "Whether to store the generated password in KV"
  default     = true
}
