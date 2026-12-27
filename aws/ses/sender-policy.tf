locals {
  application_ses_senders = {
    levizitting_com = {
      domain      = local.ses_email_identity
      path        = "levizitting-com"
      policy_name = "LevizittingComSESSender"
    }
  }
}

resource "aws_iam_policy" "application_ses_sender" {
  for_each = local.application_ses_senders

  name        = each.value.policy_name
  path        = "/applications/${each.value.path}/"
  description = "Allow ${each.value.domain} to send email from its tagged address"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ses:SendEmail",
          "ses:SendRawEmail"
        ]
        Resource = [
          aws_sesv2_email_identity.levizitting_com.arn,
          aws_sesv2_configuration_set.transactional.arn,
        ]
        Condition = {
          StringEquals = {
            "ses:FromAddress" = "$${aws:PrincipalTag/SESFromAddress}"
          }
        }
      }
    ]
  })
}
