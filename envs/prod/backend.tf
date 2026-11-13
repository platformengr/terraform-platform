terraform {
  backend "s3" {
    bucket       = "tfstate"
    key          = "prod/terraform.tfstate"
    region       = "us-east-1" # required by the backend; the local store ignores it
    use_lockfile = true        # a lock object next to the state, no DynamoDB

    # Only because the store is not AWS:
    endpoints                   = { s3 = "http://127.0.0.1:9000" }
    use_path_style              = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
  }
}
