output "namespace" {
  description = "The namespace name."
  value       = kubernetes_namespace_v1.this.metadata[0].name
}

output "deployer_service_account" {
  description = "The ServiceAccount the team's pipeline deploys with."
  value       = kubernetes_service_account_v1.deployer.metadata[0].name
}

output "viewer_groups" {
  description = "Every group with read access to the namespace."
  value       = values(local.viewers)
}

output "quota_pods" {
  description = "The team's pod quota, for the environment's capacity check."
  value       = var.quota.pods
}
