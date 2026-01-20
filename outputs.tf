output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.aws_vpc.vpc_id
}

output "public_subnet_id" {
  description = "The ID of the public subnet"
  value       = module.aws_vpc.public_subnet_id
}

output "private_subnets_ids" {
  description = "List of all private subnet IDs"
  value       = module.aws_vpc.private_subnets_ids
}

output "nat_gateway_id" {
  description = "The ID of the NAT Gateway"
  value       = module.aws_vpc.nat_gateway_id

}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = module.aws_vpc.internet_gateway_id

}

output "public_route_table_id" {
  description = "The ID of the Public Route Table"
  value       = module.aws_vpc.public_route_table_id

}

output "private_route_table_id" {
  description = "The ID of the Private Route Table"
  value       = module.aws_vpc.private_route_table_id

}

output "nat_eip_public_ip" {
  description = "The public IP of the NAT Gateway EIP"
  value       = module.aws_vpc.nat_eip_public_ip
}

output "iam_group_arn" {
  description = "ARN of the IAM developers group"
  value       = module.iam.group_arn
}

output "iam_usernames" {
  description = "IAM usernames created and added to the group"
  value       = module.iam.usernames
}