# VPC Module

A production-grade Terraform module for creating AWS VPCs with public/private subnets, NAT Gateways, and optional flow logs.

## Features

- VPC with configurable CIDR block
- Public and private subnets across 2-3 availability zones
- NAT Gateway(s) for private subnet egress (single or multi-AZ)
- Internet Gateway for public subnet connectivity
- Separate route tables for public and private subnets
- Optional VPC Flow Logs (CloudWatch or S3 destination)
- Consistent tagging across all resources

## Usage

```hcl
module "vpc" {
  source = "./modules/vpc"

  name             = "production-vpc"
  cidr             = "10.0.0.0/16"
  azs              = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnets   = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets  = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
  enable_nat_gateway = true
  single_nat_gateway = false
  enable_flow_log     = true

  tags = {
    Environment = "production"
    Owner      = "platform-team"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 5.0 |

## Providers

| Name | Version |
|------|---------|
| aws | >= 5.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Name prefix for all VPC resources | `string` | `"my-vpc"` | No |
| cidr | CIDR block for the VPC | `string` | `"10.0.0.0/16"` | No |
| azs | List of availability zones to use for subnets | `list(string)` | `["us-east-1a", "us-east-1b", "us-east-1c"]` | No |
| public_subnets | List of public subnet CIDR blocks | `list(string)` | `["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]` | No |
| private_subnets | List of private subnet CIDR blocks | `list(string)` | `["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]` | No |
| enable_nat_gateway | Whether to create NAT Gateways for private subnet egress | `bool` | `true` | No |
| single_nat_gateway | Use a single NAT Gateway for all private subnets (cost savings) | `bool` | `false` | No |
| enable_flow_log | Whether to enable VPC Flow Logs | `bool` | `false` | No |
| flow_log_destination_type | Destination type for flow logs: cloud-watch-logs or s3 | `string` | `"cloud-watch-logs"` | No |
| tags | Additional tags to apply to all resources | `map(string)` | `{}` | No |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | The ID of the VPC |
| vpc_arn | The ARN of the VPC |
| vpc_cidr_block | The CIDR block of the VPC |
| internet_gateway_id | The ID of the Internet Gateway |
| public_subnet_ids | List of IDs of public subnets |
| private_subnet_ids | List of IDs of private subnets |
| public_subnet_cidrs | List of CIDR blocks of public subnets |
| private_subnet_cidrs | List of CIDR blocks of private subnets |
| nat_gateway_ids | List of NAT Gateway IDs |
| nat_gateway_public_ips | List of public IPs of NAT Gateways |
| public_route_table_id | ID of the public route table |
| private_route_table_ids | List of IDs of private route tables |
| availability_zones | List of availability zones used |
