# <img src=".gitlab/proxmox.png" alt="proxmox" height="30"/> proxmox-container

Moduł opentofu do zarządzanie kontenerami LXC (CT) w środowisku Proxmox VE.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.10.5 |
| <a name="requirement_null"></a> [null](#requirement\_null) | 3.3.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | 3.9.0 |
| <a name="requirement_vault"></a> [vault](#requirement\_vault) | 5.9.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_null"></a> [null](#provider\_null) | 3.3.0 |
| <a name="provider_random"></a> [random](#provider\_random) | 3.9.0 |
| <a name="provider_vault"></a> [vault](#provider\_vault) | 5.9.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [null_resource.userpass_policies](https://registry.terraform.io/providers/hashicorp/null/3.3.0/docs/resources/resource) | resource |
| [random_password.this](https://registry.terraform.io/providers/hashicorp/random/3.9.0/docs/resources/password) | resource |
| [vault_auth_backend.userpass](https://registry.terraform.io/providers/hashicorp/vault/5.9.0/docs/resources/auth_backend) | resource |
| [vault_generic_endpoint.this](https://registry.terraform.io/providers/hashicorp/vault/5.9.0/docs/resources/generic_endpoint) | resource |
| [vault_kv_secret_v2.keep](https://registry.terraform.io/providers/hashicorp/vault/5.9.0/docs/resources/kv_secret_v2) | resource |
| [vault_kv_secret_v2.password](https://registry.terraform.io/providers/hashicorp/vault/5.9.0/docs/resources/kv_secret_v2) | resource |
| [vault_policy.kv_rw](https://registry.terraform.io/providers/hashicorp/vault/5.9.0/docs/resources/policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_default_password_kv_path"></a> [default\_password\_kv\_path](#input\_default\_password\_kv\_path) | KV path where the generated initial password is stored | `string` | n/a | yes |
| <a name="input_manage_userpass_auth_backend"></a> [manage\_userpass\_auth\_backend](#input\_manage\_userpass\_auth\_backend) | Whether this module should create the userpass auth backend. Set true in only one module instance. | `bool` | `true` | no |
| <a name="input_password_length"></a> [password\_length](#input\_password\_length) | Generated password length | `number` | `24` | no |
| <a name="input_policies"></a> [policies](#input\_policies) | Vault policies to assign in addition to the generated user KV policy | `list(string)` | `[]` | no |
| <a name="input_policy_name"></a> [policy\_name](#input\_policy\_name) | Generated RW policy name. {{username}} is replaced with username. | `string` | `"users-{{username}}"` | no |
| <a name="input_store_password_in_kv"></a> [store\_password\_in\_kv](#input\_store\_password\_in\_kv) | Whether to store the generated password in KV | `bool` | `true` | no |
| <a name="input_user_kv_mount"></a> [user\_kv\_mount](#input\_user\_kv\_mount) | KV v2 mount containing user secret namespaces | `string` | `"users"` | no |
| <a name="input_username"></a> [username](#input\_username) | Vault userpass username | `string` | n/a | yes |
| <a name="input_userpass_mount"></a> [userpass\_mount](#input\_userpass\_mount) | Userpass auth mount path without the auth/ prefix | `string` | `"userpass"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_password"></a> [password](#output\_password) | Wygenerowane hasło (sensitive) |
| <a name="output_policy_name"></a> [policy\_name](#output\_policy\_name) | Nazwa utworzonej polityki |
| <a name="output_username"></a> [username](#output\_username) | Nazwa użytkownika |
<!-- END_TF_DOCS -->

---

## Contributions

Jeśli masz pomysły na ulepszenia, zgłoś problemy, rozwidl repozytorium lub utwórz Merge Request. Wszystkie wkłady są mile widziane!
[Contributions](CONTRIBUTING.md)

---

## License

[Licencja](LICENSE) oparta na zasadach Creative Commons BY-NC-SA 4.0, dostosowana do potrzeb projektu.

---

## Author Information

| ![Maciej Rachuna](https://gitlab.com/uploads/-/system/user/avatar/8161705/avatar.png?width=120px) |
|---------------------------------------------------------------------------------------------------|
| [Maciej Rachuna](https://gitlab.commrachuna)                                                      |
