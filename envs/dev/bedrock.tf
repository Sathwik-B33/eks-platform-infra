data "aws_caller_identity" "current" {}

resource "aws_iam_role" "rag_service" {
  name               = "${var.cluster_name}-rag-service"
  assume_role_policy = data.aws_iam_policy_document.eso_trust.json
}

data "aws_iam_policy_document" "bedrock_invoke" {
  statement {
    effect  = "Allow"
    actions = ["bedrock:InvokeModel"]
    resources = [
      "arn:aws:bedrock:*::foundation-model/*",
      "arn:aws:bedrock:*:${data.aws_caller_identity.current.account_id}:inference-profile/*",
    ]
  }
}

resource "aws_iam_role_policy" "rag_service" {
  role   = aws_iam_role.rag_service.id
  policy = data.aws_iam_policy_document.bedrock_invoke.json
}

resource "aws_eks_pod_identity_association" "rag_service" {
  cluster_name    = module.eks.cluster_name
  namespace       = "rag"
  service_account = "rag-service"
  role_arn        = aws_iam_role.rag_service.arn
}