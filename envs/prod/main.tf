module "checkout" {
  source = "../../modules/team-namespace"

  team        = "checkout"
  environment = var.environment
  quota       = { pods = 40, cpu = "8", memory = "16Gi" }
}

module "catalog" {
  source = "../../modules/team-namespace"

  team        = "catalog"
  environment = var.environment
  quota       = { pods = 20, cpu = "4", memory = "12Gi" }
}

module "payments" {
  source = "../../modules/team-namespace"

  team          = "payments"
  environment   = var.environment
  quota         = { pods = 30 }
  extra_viewers = { audit = "team-finance-audit" }
}
