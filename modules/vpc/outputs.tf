output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.Main_VPC.id
}

output "public_subnet_id" {
  description = "The ID of the public subnet"
  value       = aws_subnet.Main_VPC_Public_Subnet.id
}

output "private_subnets_ids" {
  description = "List of all private subnet IDs"
  value       = [
    aws_subnet.Main_VPC_Private_Subnet_1.id,
    aws_subnet.Main_VPC_Private_Subnet_2.id
  ]
}

output "nat_gateway_id" {
  description = "The ID of the NAT Gateway"
  value       = aws_nat_gateway.Main_VPC_NAT_GW.id
  
}

output "internet_gateway_id" {
  description = "The ID of the Internet Gateway"
  value       = aws_internet_gateway.Main_VPC_IGW.id
  
}

output "public_route_table_id" {
  description = "The ID of the Public Route Table"
  value       = aws_route_table.Main_VPC_Public_RT.id
  
}

output "private_route_table_id" {
  description = "The ID of the Private Route Table"
  value       = aws_route_table.Main_VPC_Private_RT.id
  
}

output "nat_eip_public_ip" {
  description = "The public IP of the NAT Gateway EIP"
  value = aws_eip.Main_VPC_NAT_EIP.public_ip
}