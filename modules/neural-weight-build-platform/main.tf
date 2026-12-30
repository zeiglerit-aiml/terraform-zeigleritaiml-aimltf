locals {
  common_labels = merge(var.labels, {
    "app.kubernetes.io/part-of"    = "neural-network-build-platform"
    "app.kubernetes.io/managed-by" = "terraform"
  })

  workers = {
    python = { image = var.python_image, replicas = var.python_replicas }
    rust   = { image = var.rust_image, replicas = var.rust_replicas }
    cpp    = { image = var.cpp_image, replicas = var.cpp_replicas }
  }
}

resource "kubernetes_namespace_v1" "build" {
  metadata {
    name   = var.namespace
    labels = local.common_labels
  }
}

resource "kubernetes_service_account_v1" "worker" {
  metadata {
    name      = "neural-build-worker"
    namespace = kubernetes_namespace_v1.build.metadata[0].name
    labels    = local.common_labels
  }

  automount_service_account_token = false
}

resource "kubernetes_resource_quota_v1" "workers" {
  metadata {
    name      = "neural-build-quota"
    namespace = kubernetes_namespace_v1.build.metadata[0].name
  }

  spec {
    hard = {
      pods                   = "20"
      "requests.cpu"         = "8"
      "requests.memory"      = "16Gi"
      "limits.cpu"           = "16"
      "limits.memory"        = "32Gi"
      persistentvolumeclaims = "2"
    }
  }
}

resource "kubernetes_persistent_volume_claim_v1" "artifacts" {
  metadata {
    name      = "neural-build-artifacts"
    namespace = kubernetes_namespace_v1.build.metadata[0].name
    labels    = local.common_labels
  }

  spec {
    access_modes       = ["ReadWriteMany"]
    storage_class_name = var.storage_class_name

    resources {
      requests = {
        storage = var.artifact_storage_size
      }
    }
  }
}

resource "kubernetes_deployment_v1" "worker" {
  for_each = local.workers

  metadata {
    name      = "${each.key}-worker"
    namespace = kubernetes_namespace_v1.build.metadata[0].name
    labels = merge(local.common_labels, {
      "app.kubernetes.io/name"    = "${each.key}-worker"
      "neural-build.example.dev/role" = each.key
    })
  }

  spec {
    replicas = each.value.replicas

    selector {
      match_labels = {
        "app.kubernetes.io/name" = "${each.key}-worker"
      }
    }

    template {
      metadata {
        labels = {
          "app.kubernetes.io/name"        = "${each.key}-worker"
          "neural-build.example.dev/role" = each.key
        }
      }

      spec {
        service_account_name            = kubernetes_service_account_v1.worker.metadata[0].name
        automount_service_account_token = false

        container {
          name              = each.key
          image             = each.value.image
          image_pull_policy = "IfNotPresent"
          command           = ["sh", "-c", "while true; do sleep 3600; done"]

          resources {
            requests = {
              cpu    = var.worker_cpu_request
              memory = var.worker_memory_request
            }
            limits = {
              cpu    = var.worker_cpu_limit
              memory = var.worker_memory_limit
            }
          }

          volume_mount {
            name       = "artifacts"
            mount_path = "/workspace"
          }
        }

        volume {
          name = "artifacts"

          persistent_volume_claim {
            claim_name = kubernetes_persistent_volume_claim_v1.artifacts.metadata[0].name
          }
        }
      }
    }
  }
}
