# Optional: the same setup on a real cloud

**Optional. Needs your own AWS account. Not required for any lab or for the certificate.** It costs a little money.

## 1. State on real S3

The backend block loses the lines that exist only for the local store:

```hcl
terraform {
  backend "s3" {
    bucket       = "your-org-tfstate"
    key          = "dev/terraform.tfstate"
    region       = "eu-north-1"
    use_lockfile = true
    encrypt      = true
  }
}
```

The bucket has **versioning** on (a bad write can be rolled back), default encryption, public access blocked, and a
policy that lets the pipeline's role and a few people read it. One bucket per company is common; one prefix
(`key`) per environment, with separate roles for dev and prod, so dev's pipeline cannot read prod's state.

## 2. Plan on the pull request, apply after approval

A fourth job, with GitHub OIDC to a read-only role (no stored keys):

```yaml
  plan:
    runs-on: ubuntu-24.04
    permissions: { contents: read, id-token: write, pull-requests: write }
    strategy: { matrix: { dir: [envs/dev, envs/prod] } }
    steps:
      - uses: actions/checkout@v7
      - uses: aws-actions/configure-aws-credentials@v6
        with: { role-to-assume: arn:aws:iam::123456789012:role/tf-plan, aws-region: eu-north-1 }
      - uses: hashicorp/setup-terraform@v4
        with: { terraform_version: 1.17.2, terraform_wrapper: false }
      - run: terraform -chdir=${{ matrix.dir }} init -lockfile=readonly
      - run: terraform -chdir=${{ matrix.dir }} plan -out=tfplan -detailed-exitcode -no-color
```

Post the plan as a pull request comment (a small script or an action you trust). After merge, an `apply` job in a
protected GitHub environment with required reviewers applies exactly the saved file:
`terraform apply tfplan`. Prod's environment needs an approval; dev's applies on merge.

## 3. Nightly drift check

```yaml
on:
  schedule: [{ cron: "0 3 * * *" }]
```

with `terraform plan -refresh-only -detailed-exitcode` per environment. Exit code 2 means something changed outside
Terraform: alert, then decide, as in module 07.
