# terraform-platform

The reference repo of the PlatformEngr course **Terraform: infrastructure as code for platform teams**
(<https://www.platformengr.com/learn/terraform/>). It is the finished state of the repo you build in the course,
`tf-platform`: a platform team's Terraform for a shared Kubernetes cluster, where every product team gets the same
kit (a namespace, a quota, default limits and RBAC) from one module, in two environments, with locked remote state,
tests and a pipeline on every pull request.

Everything runs on your laptop: a one-node kind cluster and an S3-compatible state store in Docker. No cloud account.

## What is in here

| Path | What it is | Owner | Module |
| --- | --- | --- | --- |
| [cluster/kind.yaml](cluster/kind.yaml) | The cluster: one node, context `kind-tf` | Platform team | 00 |
| [state/compose.yaml](state/compose.yaml) | The state store: bucket `tfstate` on 127.0.0.1:9000 | Platform team | 03 |
| [modules/team-namespace/](modules/team-namespace/) | The kit every team gets: 7 objects, typed inputs, tests | Platform team | 04, 06, 09 |
| [envs/dev/](envs/dev/) | Which teams exist in dev and their sizes | Platform team; product teams propose by pull request | 01 to 09 |
| [envs/prod/](envs/prod/) | The same for prod | Platform team only | 05 |
| [policy/tenancy.rego](policy/tenancy.rego) | Two rules conftest checks on every pull request | Platform team | 06 |
| [.github/](.github/) | The pipeline, Dependabot, CODEOWNERS | Platform team | 05 to 07 |
| [labs/upgrade/](labs/upgrade/) | Debugging lab 2: a configuration from provider 2.x | Platform team | 08 |
| [docs/](docs/) | Debugging table, onboarding checklist, secrets, the optional cloud setup | Platform team | 03, 08, 09 |

## Versions

| What | Version | Where |
| --- | --- | --- |
| Terraform | 1.17.2 (any 1.11 or newer works) | `required_version` in every `versions.tf`; exact in the workflow |
| OpenTofu | 1.13.9 (any 1.11 or newer works) | `.github/workflows/terraform.tofu.yaml` |
| Kubernetes provider | 3.5.0 (the course starts on 3.4.0 and upgrades in module 07) | `envs/*/versions.tf`, `.terraform.lock.hcl` |
| Random provider | 3.9.1 | `envs/*/versions.tf` |
| kind node image (Kubernetes) | v1.37.0, by digest | `cluster/kind.yaml` |
| State store | Versity S3 Gateway v1.11.0, by digest | `state/compose.yaml` |
| conftest | v0.71.1, by digest | `.github/workflows/*.yaml` |
| GitHub Actions | checkout v7.0.1, setup-terraform v4.0.1, setup-opentofu v2.0.2, by commit | `.github/workflows/*.yaml` |

A provider bump is one pull request: the version in `versions.tf`, `init -upgrade`, the lock file diff, and a plan
that says `No changes.` Dependabot proposes them.

## Terraform or OpenTofu

The course works with both. Pick one command per repo and keep it.

| | Terraform | OpenTofu |
| --- | --- | --- |
| Command | `terraform` | `tofu` |
| Lock file provider address | `registry.terraform.io/hashicorp/kubernetes` | `registry.opentofu.org/hashicorp/kubernetes` |
| CI | `terraform.yaml` | `terraform.tofu.yaml`, copied over `terraform.yaml` |
| Dependabot | `package-ecosystem: terraform` | `package-ecosystem: opentofu` |

The lock files in this repo are Terraform's. On the OpenTofu track your own `init` writes OpenTofu's.

## What is simplified

- Dev and prod are namespaces on one laptop cluster. In a company they are separate clusters or accounts.
- The state store has one user that can do everything, no versioning and no encryption. See [docs/cloud.md](docs/cloud.md).
- Applies run from your laptop. The pipeline checks files only; planning against real state on a pull request needs a
  reachable backend, also in `docs/cloud.md`.
- Users and groups come from `kubectl --as`. In a company they come from the identity provider.
