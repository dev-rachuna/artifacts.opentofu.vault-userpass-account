terraform {
  required_version = ">= 1.10.5"
  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "5.9.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "3.3.0"
    }
  }
}
