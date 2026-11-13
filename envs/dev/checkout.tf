# team-checkout's extras in dev: who to call, and the database password, which never enters state.
resource "kubernetes_config_map_v1" "checkout_contact" {
  metadata {
    name      = "team-contact"
    namespace = module.checkout.namespace
  }
  data = {
    oncall = "#checkout-oncall"
  }
}

ephemeral "random_password" "checkout_db" {
  length  = 24
  special = false
}

resource "kubernetes_secret_v1" "checkout_db" {
  metadata {
    name      = "checkout-db"
    namespace = module.checkout.namespace
  }
  data_wo = {
    password = ephemeral.random_password.checkout_db.result
  }
  data_wo_revision = 1
}
