locals {
  namespace     = coalesce(var.name_override, "${var.team}-${var.environment}")
  deployer_name = "deployer"
  labels = {
    team                           = var.team
    environment                    = var.environment
    "app.kubernetes.io/managed-by" = "terraform"
    "platformengr.com/kit"         = "v1"
  }
  viewers = merge({ team = "team-${var.team}" }, var.extra_viewers)
}

resource "kubernetes_namespace_v1" "this" {
  metadata {
    name   = local.namespace
    labels = local.labels
    annotations = {
      "platformengr.com/deployer" = local.deployer_name
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "kubernetes_resource_quota_v1" "this" {
  metadata {
    name      = "team-quota"
    namespace = kubernetes_namespace_v1.this.metadata[0].name
  }
  spec {
    hard = {
      pods              = tostring(var.quota.pods)
      "requests.cpu"    = var.quota.cpu
      "requests.memory" = var.quota.memory
    }
  }
}

resource "kubernetes_limit_range_v1" "this" {
  metadata {
    name      = "team-limits"
    namespace = kubernetes_namespace_v1.this.metadata[0].name
  }
  spec {
    limit {
      type            = "Container"
      default         = { memory = "256Mi" }
      default_request = { cpu = "100m", memory = "128Mi" }
    }
  }
}
