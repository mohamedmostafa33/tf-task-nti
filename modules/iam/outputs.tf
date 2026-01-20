output "group_arn" {
  description = "ARN of the IAM group"
  value       = aws_iam_group.developers.arn
}

output "usernames" {
  description = "List of IAM user names created"
  value       = var.users
}
