module "checkout" {
  source = "../../modules/team-namespace"

  team        = "checkout"
  environment = var.environment
}

module "catalog" {
  source = "../../modules/team-namespace"

  team        = "catalog"
  environment = var.environment
  quota       = { pods = 20 }
}

module "search" {
  source = "../../modules/team-namespace"

  team        = "search"
  environment = var.environment
}

module "payments" {
  source = "../../modules/team-namespace"

  team          = "payments"
  environment   = var.environment
  quota         = { pods = 10 }
  extra_viewers = { audit = "team-finance-audit" }
}
