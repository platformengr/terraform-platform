check "quotas_fit_the_cluster" {
  assert {
    condition     = sum([for m in [module.checkout, module.catalog, module.search, module.payments] : m.quota_pods]) <= var.cluster_pod_capacity
    error_message = "The teams' pod quotas add up to more than the cluster can run."
  }
}
