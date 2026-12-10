terraform {
  required_version = ">= 1.9.0"

  backend "kubernetes" {
    secret_suffix = "fastapi-state"
  }

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.33.0"
    }
  }
}

provider "kubernetes" {}

variable "namespace_name" {
  description = "Existing OpenShift Developer Sandbox namespace"
  type        = string
}

resource "kubernetes_config_map" "app_config" {
  metadata {
    name      = "fastapi-config"
    namespace = var.namespace_name
  }

  data = {
    APP_NAME = "fastapi-starter"
    APP_ENV  = "production"
  }
}
