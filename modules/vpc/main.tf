data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "Main_VPC" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
  
}

resource "aws_subnet" "Main_VPC_Public_Subnet" {
  vpc_id                  = aws_vpc.Main_VPC.id
  cidr_block              = var.public_subnet_cidr
  availability_zone = "${data.aws_availability_zones.available.names[0]}"
  map_public_ip_on_launch = true
  
  tags = {
    Name = "${var.vpc_name}-public-subnet"
  }

}

resource "aws_subnet" "Main_VPC_Private_Subnet_1" {
  vpc_id            = aws_vpc.Main_VPC.id
  cidr_block        = var.private_subnet_1_cidr
  availability_zone = "${data.aws_availability_zones.available.names[1]}"
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.vpc_name}-private-subnet-1"
  }
  
}

resource "aws_subnet" "Main_VPC_Private_Subnet_2" {
  vpc_id            = aws_vpc.Main_VPC.id
  cidr_block        = var.private_subnet_2_cidr
  availability_zone = "${data.aws_availability_zones.available.names[2]}"
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.vpc_name}-private-subnet-2"
  }
 
}

resource "aws_internet_gateway" "Main_VPC_IGW" {
  vpc_id = aws_vpc.Main_VPC.id

  tags = {
    Name = "${var.vpc_name}-igw"
  }
  
}

resource "aws_eip" "Main_VPC_NAT_EIP" {
  domain = "vpc"

  tags = {
    Name = "${var.vpc_name}-nat-eip"
  }
  
}

resource "aws_nat_gateway" "Main_VPC_NAT_GW" {
  allocation_id = aws_eip.Main_VPC_NAT_EIP.id
  subnet_id     = aws_subnet.Main_VPC_Public_Subnet.id

  tags = {
    Name = "${var.vpc_name}-nat-gw"
  }
}

resource "aws_route_table" "Main_VPC_Public_RT" {
  vpc_id = aws_vpc.Main_VPC.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.Main_VPC_IGW.id
  }

  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
  
}

resource "aws_route_table_association" "Main_VPC_Public_RTA" {
  subnet_id      = aws_subnet.Main_VPC_Public_Subnet.id
  route_table_id = aws_route_table.Main_VPC_Public_RT.id
  
}

resource "aws_route_table" "Main_VPC_Private_RT" {
  vpc_id = aws_vpc.Main_VPC.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.Main_VPC_NAT_GW.id
  }

  tags = {
    Name = "${var.vpc_name}-private-rt"
  }
  
}

resource "aws_route_table_association" "Main_VPC_Private_RTA_1" {
  subnet_id      = aws_subnet.Main_VPC_Private_Subnet_1.id
  route_table_id = aws_route_table.Main_VPC_Private_RT.id

}

resource "aws_route_table_association" "Main_VPC_Private_RTA_2" {
  subnet_id      = aws_subnet.Main_VPC_Private_Subnet_2.id
  route_table_id = aws_route_table.Main_VPC_Private_RT.id
  
}