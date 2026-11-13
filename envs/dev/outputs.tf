output "checkout_namespace" {
  description = "The namespace team-checkout deploys into."
  value       = module.checkout.namespace
}

output "viewer_groups" {
  description = "Every group with read access to a namespace in this environment."
  value       = flatten([for m in [module.checkout, module.catalog, module.search, module.payments] : m.viewer_groups])
}
