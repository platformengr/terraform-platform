# Plans the module against a fake provider: no cluster, no credentials. Run with: terraform test
mock_provider "kubernetes" {}

variables {
  team        = "checkout"
  environment = "dev"
}

run "names_the_namespace_team_dash_environment" {
  command = plan

  assert {
    condition     = kubernetes_namespace_v1.this.metadata[0].name == "checkout-dev"
    error_message = "The namespace must be named <team>-<environment>."
  }
}

run "quota_defaults_to_ten_pods" {
  command = plan

  assert {
    condition     = kubernetes_resource_quota_v1.this.spec[0].hard["pods"] == "10"
    error_message = "A team that sets no quota gets 10 pods."
  }
}

run "rejects_unknown_environment" {
  command = plan

  variables {
    environment = "staging"
  }

  expect_failures = [var.environment]
}

run "deployer_cannot_read_secrets" {
  command = plan

  assert {
    condition     = !contains(flatten([for r in kubernetes_role_v1.deployer.rule : r.resources]), "secrets")
    error_message = "The deployer role must not include secrets."
  }
}

run "extra_viewer_gets_a_second_binding" {
  command = plan

  variables {
    extra_viewers = { audit = "team-finance-audit" }
  }

  assert {
    condition     = length(kubernetes_role_binding_v1.view) == 2
    error_message = "A team with one extra viewer gets two read-only bindings."
  }
}
