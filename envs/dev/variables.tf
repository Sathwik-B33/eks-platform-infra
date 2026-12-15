variable "region" {
  type    = string
  default = "us-east-1"
}
variable "cluster_name" {
  type    = string
  default = "eks-platform-dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "kubernetes_version" {
  type = string
}

variable "admin_cidrs" {
  description = "IPs allowed to reach the EKS API"
  type        = list(string)
}

variable "gitops_repo_url" {
  type    = string
  default = "https://github.com/Sathwik-B33/eks-platform-gitops.git"
}