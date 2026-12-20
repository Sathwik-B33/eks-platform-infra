provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project     = "eks-platform"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}

