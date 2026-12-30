output "namespace" {
  description = "Namespace hosting neural network build workers."
  value       = kubernetes_namespace_v1.build.metadata[0].name
}

output "worker_deployments" {
  description = "Python, Rust, and C++ worker Deployment names."
  value       = { for name, deployment in kubernetes_deployment_v1.worker : name => deployment.metadata[0].name }
}

output "artifact_claim" {
  description = "Shared persistent volume claim mounted at /workspace."
  value       = kubernetes_persistent_volume_claim_v1.artifacts.metadata[0].name
}
