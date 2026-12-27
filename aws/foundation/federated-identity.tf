resource "aws_iam_openid_connect_provider" "lz_k3s" {
  url = "https://${var.foundation.k3s_oidc_issuer}"

  client_id_list = [
    "sts.amazonaws.com"
  ]

  tags = {
    ManagedBy  = "OpenTofu"
    Repository = "glitchedmob/infra-vm-workloads"
  }
}

resource "aws_iam_policy" "lz_k3s_kubernetes_workload_boundary" {
  name        = var.foundation.k3s_workload_boundary_name
  path        = var.foundation.k3s_policy_path
  description = "Require LZ K3s workload roles to be used only by Kubernetes service accounts"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "AllowWorkloadPermissions"
        Effect   = "Allow"
        Action   = "*"
        Resource = "*"
      },
      {
        Sid      = "DenyOtherFederatedProviders"
        Effect   = "Deny"
        Action   = "*"
        Resource = "*"
        Condition = {
          ArnNotEquals = {
            "aws:FederatedProvider" = aws_iam_openid_connect_provider.lz_k3s.arn
          }
        }
      },
      {
        Sid      = "DenyNonServiceAccountSubjects"
        Effect   = "Deny"
        Action   = "*"
        Resource = "*"
        Condition = {
          StringNotLike = {
            "${var.foundation.k3s_oidc_issuer}:sub" = "system:serviceaccount:*:*"
          }
        }
      },
      {
        Sid      = "DenyUnexpectedAudience"
        Effect   = "Deny"
        Action   = "*"
        Resource = "*"
        Condition = {
          StringNotEquals = {
            "${var.foundation.k3s_oidc_issuer}:aud" = "sts.amazonaws.com"
          }
        }
      },
      {
        Sid    = "DenyPrivilegeEscalation"
        Effect = "Deny"
        Action = [
          "account:*",
          "iam:*",
          "identitystore:*",
          "organizations:*",
          "sso:*",
          "sso-directory:*",
          "sts:AssumeRole",
          "sts:AssumeRoleWithSAML",
          "sts:AssumeRoleWithWebIdentity",
          "sts:GetFederationToken",
          "sts:GetSessionToken",
        ]
        Resource = "*"
      },
    ]
  })
}
