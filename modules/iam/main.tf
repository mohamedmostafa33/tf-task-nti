resource "aws_iam_group" "developers" {
  name = var.group_name
}

resource "aws_iam_user" "users" {
  for_each = toset(var.users)
  name     = each.value
}

resource "aws_iam_group_membership" "developers_membership" {
  name  = "developers-membership"
  group = aws_iam_group.developers.name
  users = [for user in aws_iam_user.users : user.name]
}

locals {
  managed_policy_arns = {
    s3_rw   = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
    ec2_all = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
    ddb_ro  = "arn:aws:iam::aws:policy/AmazonDynamoDBReadOnlyAccess"
    rds_ro  = "arn:aws:iam::aws:policy/AmazonRDSReadOnlyAccess"
  }
}

resource "aws_iam_policy" "eks_read_write" {
  name        = "${var.group_name}-eks-read-write"
  description = "Read/write access to EKS resources for ${var.group_name} group"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["eks:*"]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_group_policy_attachment" "managed" {
  for_each  = local.managed_policy_arns
  group     = aws_iam_group.developers.name
  policy_arn = each.value
}

resource "aws_iam_group_policy_attachment" "eks_rw" {
  group      = aws_iam_group.developers.name
  policy_arn = aws_iam_policy.eks_read_write.arn
}
