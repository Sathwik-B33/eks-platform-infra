resource "random_password" "podinfo_api_key" {
  length  = 32
  special = false
}

resource "aws_secretsmanager_secret" "podinfo" {
  name                    = "${var.cluster_name}/podinfo"
  recovery_window_in_days = 0
}

resource "aws_secretsmanager_secret_version" "podinfo" {
  secret_id = aws_secretsmanager_secret.podinfo.id
  secret_string = jsonencode({
    api_key = random_password.podinfo_api_key.result
  })
}

data "aws_iam_policy_document" "eso_trust" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole", "sts:TagSession"]
    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "external_secrets" {
  name               = "${var.cluster_name}-external-secrets"
  assume_role_policy = data.aws_iam_policy_document.eso_trust.json
}

data "aws_iam_policy_document" "eso_read" {
  statement {
    effect = "Allow"
    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret",
    ]
    resources = [
      "arn:aws:secretsmanager:${var.region}:*:secret:${var.cluster_name}/*"
    ]
  }
}

resource "aws_iam_role_policy" "external_secrets" {
  role   = aws_iam_role.external_secrets.id
  policy = data.aws_iam_policy_document.eso_read.json
}

resource "aws_eks_pod_identity_association" "external_secrets" {
  cluster_name    = module.eks.cluster_name
  namespace       = "external-secrets"
  service_account = "external-secrets"
  role_arn        = aws_iam_role.external_secrets.arn
}