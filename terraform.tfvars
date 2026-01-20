vpc_cidr              = "10.0.0.0/16"
vpc_name              = "Main_VPC"
public_subnet_cidr    = "10.0.1.0/24"
private_subnet_1_cidr = "10.0.2.0/24"
private_subnet_2_cidr = "10.0.3.0/24"
aws_region            = "us-east-1"
iam_group_name        = "developers"
iam_users = [
  "user1", "user2", "user3",
  "user4", "user5", "user6"
]