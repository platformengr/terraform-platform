# Namespaces that teams made by hand before Terraform managed them (modules 07 and 09).
import {
  to = module.search.kubernetes_namespace_v1.this
  id = "search-dev"
}

import {
  to = module.payments.kubernetes_namespace_v1.this
  id = "payments-dev"
}
