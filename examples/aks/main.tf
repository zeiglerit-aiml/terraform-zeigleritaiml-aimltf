terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.25.0, < 3.0.0"
    }
  }
}

# Authenticate to an existing AKS cluster before running Terraform:
# az aks get-credentials --resource-group <resource-group> --name <cluster-name>
provider "kubernetes" {
  config_path = pathexpand("~/.kube/config")
}

module "neural_weight_build_platform" {
  source = "../../modules/neural-weight-build-platform"

  namespace             = "neural-build"
  artifact_storage_size = "20Gi"
  storage_class_name    = "azurefile-csi"

  python_replicas = 1
  rust_replicas   = 1
  cpp_replicas    = 1

  labels = {
    "platform.example.dev/component"   = "neural-build"
    "platform.example.dev/environment" = "demo"
  }
}
