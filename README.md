# tf-task-nti

Terraform configuration for an enterprise-ready AWS foundation: VPC networking with public/private subnets, NAT/IGW routing, and an IAM developers group with managed policies plus EKS read/write access.

## What this stack provides
- VPC with DNS support, one public subnet, two private subnets, IGW, NAT Gateway, and routing tables
- IAM group `developers` (name configurable), user creation from a list, membership wiring, and policy attachments
- Managed policies: S3 full access, EC2 full access, DynamoDB read-only, RDS read-only
- Custom policy: EKS read/write access attached to the group
- Clear outputs for VPC IDs, route tables, NAT EIP, and IAM group/user details

## Prerequisites
- Terraform 1.6+
- AWS credentials able to create VPC, networking, IAM resources

## Layout
- `main.tf` – root wiring for VPC and IAM modules
- `variables.tf` / `terraform.tfvars` – input definitions and environment values
- `modules/vpc` – VPC, subnets, NAT, routing, IGW
- `modules/iam` – IAM group, users, managed policy attachments, custom EKS RW policy
- `outputs.tf` – consolidated outputs from both modules

## Usage
1) Install providers & backends
```
terraform init
```
2) Review the execution plan
```
terraform plan -out=tfplan
```
3) Apply
```
terraform apply tfplan
```

## Root inputs
- `aws_region` (string)
- `vpc_cidr` (string)
- `vpc_name` (string)
- `public_subnet_cidr` (string)
- `private_subnet_1_cidr` (string)
- `private_subnet_2_cidr` (string)
- `iam_group_name` (string) – default `developers`
- `iam_users` (list(string))

## Example terraform.tfvars
```
vpc_cidr              = "10.0.0.0/16"
vpc_name              = "Main_VPC"
public_subnet_cidr    = "10.0.1.0/24"
private_subnet_1_cidr = "10.0.2.0/24"
private_subnet_2_cidr = "10.0.3.0/24"
aws_region            = "us-east-1"
iam_group_name        = "developers"
iam_users             = ["user1", "user2", "user3", "user4", "user5", "user6"]
```
