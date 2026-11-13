# checkout's first three objects were written in this directory, then moved into the module (module 04).
moved {
  from = kubernetes_namespace_v1.checkout
  to   = module.checkout.kubernetes_namespace_v1.this
}

moved {
  from = kubernetes_resource_quota_v1.checkout
  to   = module.checkout.kubernetes_resource_quota_v1.this
}

moved {
  from = kubernetes_limit_range_v1.checkout
  to   = module.checkout.kubernetes_limit_range_v1.this
}
