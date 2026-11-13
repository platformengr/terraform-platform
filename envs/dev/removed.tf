# team-reporting left (capstone). Terraform forgets its objects; deleting the namespace was a separate, deliberate step.
removed {
  from = module.reporting

  lifecycle {
    destroy = false
  }
}
