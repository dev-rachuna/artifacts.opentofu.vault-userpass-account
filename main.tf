resource "random_password" "this" {
  length  = var.password_length
  special = true
}

locals {
  userpass_path = trim(var.userpass_mount, "/")
  user_policies = concat(var.policies, [vault_policy.kv_rw.name])
}

resource "vault_auth_backend" "userpass" {
  count = var.manage_userpass_auth_backend ? 1 : 0

  type = "userpass"
  path = local.userpass_path
}

resource "vault_policy" "kv_rw" {
  name   = replace(var.policy_name, "{{username}}", var.username)
  policy = <<-EOF
    path "users/data/${var.username}" {
      capabilities = ["create", "read", "update", "delete", "list"]
    }
    path "users/data/${var.username}/*" {
      capabilities = ["create", "read", "update", "delete"]
    }

    path "users/metadata/${var.username}" {
      capabilities = ["list"]
    }
    path "users/metadata/${var.username}/*" {
      capabilities = ["create", "read", "update", "delete", "list"]
    }

    path "users/metadata/" {
      capabilities = ["list"]
    }
    path "users/list" {
      capabilities = ["list"]
    }

    path "users/config" {
      capabilities = ["read"]
    }

    path "auth/${local.userpass_path}/users/${var.username}/password" {
      capabilities = ["update"]
    }
    EOF
}

resource "vault_generic_endpoint" "this" {
  path = "auth/${local.userpass_path}/users/${var.username}"
  data_json = jsonencode({
    password       = random_password.this.result
    token_policies = local.user_policies
  })

  lifecycle {
    ignore_changes = [data_json]
  }

  depends_on = [vault_auth_backend.userpass]
}

resource "null_resource" "userpass_policies" {
  triggers = {
    username = var.username
    policies = join(",", local.user_policies)
  }

  provisioner "local-exec" {
    command = <<-CMD
      curl -sk -X POST "$VAULT_ADDR/v1/auth/${local.userpass_path}/users/${var.username}/policies" \
        -H "X-Vault-Token: $VAULT_TOKEN" \
        -H "Content-Type: application/json" \
        -d '{"token_policies": "${join(",", local.user_policies)}"}'
    CMD
  }

  depends_on = [vault_generic_endpoint.this]
}

resource "vault_kv_secret_v2" "password" {
  count               = var.store_password_in_kv ? 1 : 0
  mount               = var.user_kv_mount
  name                = var.default_password_kv_path
  delete_all_versions = true
  data_json = jsonencode({
    password = random_password.this.result
  })
}

resource "vault_kv_secret_v2" "keep" {
  mount               = var.user_kv_mount
  name                = "${var.username}/.keep"
  delete_all_versions = true
  data_json = jsonencode({
    description = "Ten pojemnik należy do użytkownika ${var.username}"
  })
}
