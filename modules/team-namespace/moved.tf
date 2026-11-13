# The team's read-only binding became one instance of a for_each (capstone). Every caller gets this move.
moved {
  from = kubernetes_role_binding_v1.view
  to   = kubernetes_role_binding_v1.view["team"]
}
