output "ses_email_identity_arn" {
  description = "ARN of the SES identity used for outbound email."
  value       = aws_sesv2_email_identity.levizitting_com.arn
}

output "ses_mail_from_domain" {
  description = "Custom MAIL FROM domain used by SES."
  value       = aws_sesv2_email_identity_mail_from_attributes.levizitting_com.mail_from_domain
}
