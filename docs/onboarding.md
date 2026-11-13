# Onboarding a team

Owned by the platform team. Read every plan's last line before you apply. The bar for a module change is an empty plan
for every team that is already on it.

## Platform team

1. Ask the team for: its name, the quota per environment, any extra group that needs read access, and whether a
   namespace already exists.
2. If the module cannot express the request, change the module first, in the same pull request: a new **optional**
   input whose default keeps today's behaviour, a test (`run` block) for it, and a `moved` block for any address that
   changes. `terraform test` in `modules/team-namespace`, then `terraform plan` in every environment: existing teams
   show `No changes.` (or only `has moved to`).
3. Add `module "<team>"` to `envs/dev/main.tf` and the module to the list in `envs/dev/checks.tf`.
4. If the namespace exists already: an `import` block in `envs/dev/imports.tf`. The plan says `1 to import` and
   `0 to destroy`. If its name does not follow `<team>-<env>`, set `name_override`.
5. Plan, apply in dev, check: `kubectl get resourcequota -n <team>-dev`, `kubectl auth can-i list pods -n <team>-dev --as=x --as-group=team-<team>` (`yes`).
6. The same in `envs/prod` (`main.tf`, `checks.tf`), in the same pull request. Apply prod after dev.
7. Pull request: paste the last plan line of each environment; all checks green; a CODEOWNER reviews.

## Product team

- Says what it needs; proposes its own quota in `envs/dev/main.tf` by pull request.
- Deploys with the `deployer` ServiceAccount, which cannot read Secrets.

## When a team leaves

1. Delete its `module` block, its `import` block and its entry in `checks.tf`.
2. Add `removed { from = module.<team>  lifecycle { destroy = false } }`. The plan says `will no longer be managed by
   Terraform, but will not be destroyed`. Apply.
3. When the team confirms nothing in the namespace is needed: `kubectl delete namespace <namespace>`. A person decides
   this, not a plan. Never remove `prevent_destroy` from the module to get past the guard.
