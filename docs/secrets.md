# Secrets and state

Owned by the platform team.

## What state holds

The state of an environment (`dev/terraform.tfstate`, `prod/terraform.tfstate` in the bucket `tfstate`) holds every
attribute of every object Terraform manages, in plain text, **including values marked `sensitive`**. `sensitive` only
changes what plans and outputs print. Read access to the bucket is read access to every secret in it.

## What this repo keeps out of state

| Secret | Where it lives | How Terraform handles it |
| --- | --- | --- |
| `checkout-db` in `checkout-dev`, key `password` | The cluster only | An `ephemeral "random_password"` sent to the Secret's write-only `data_wo`. Raise `data_wo_revision` to rotate |
| The state store's keys | `state/.env` on your machine, never committed | Loaded into the shell before `init`, `plan` and `apply` |

## Never in Git

- `*.tfstate`, `*.tfstate.*`, saved plans (`tfplan`, `*.tfplan`): they hold the same values as state.
- `state/.env`.
- An `access_key` or `secret_key` in a `.tf` file.

In a company the usual owner of an application's password is a secret store that the cluster reads from
(External Secrets Operator), not Terraform.
