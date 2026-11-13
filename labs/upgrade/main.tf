resource "kubernetes_namespace" "tools" {
  metadata {
    name = "platform-tools"
    labels = {
      team = "platform"
    }
  }
}

resource "kubernetes_config_map" "banner" {
  metadata {
    name      = "banner"
    namespace = kubernetes_namespace.tools.metadata[0].name
  }
  data = {
    message = "Managed by the platform team"
  }
}
