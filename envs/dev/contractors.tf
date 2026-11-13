# team-catalog's contractors read catalog-dev for a month (module 08, lab 5). The keys are written here; only a value is computed.
resource "random_pet" "catalog_contractors" {
  length = 2
  prefix = "contractors"
}

resource "kubernetes_role_binding_v1" "catalog_extra_view" {
  for_each = {
    leads       = "team-catalog-leads"
    contractors = random_pet.catalog_contractors.id
  }

  metadata {
    name      = "view-${each.key}"
    namespace = module.catalog.namespace
  }
  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = "view"
  }
  subject {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Group"
    name      = each.value
  }
}
