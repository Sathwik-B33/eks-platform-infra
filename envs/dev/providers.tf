provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = "eks-platform"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}