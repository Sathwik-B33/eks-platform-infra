terraform {
  backend "s3" {
    bucket       = "eks-dev-tfstate-261209248142"
    key          = "global/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}