# =============================================================================
# Complete Example — VPC Module
# =============================================================================
# Provisions a production-style VPC:
#   - /16 network spread across three availability zones
#   - Public + private subnets per AZ
#   - One NAT Gateway per AZ (high availability)
#   - VPC Flow Logs shipped to CloudWatch Logs
# =============================================================================

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "../../"

  name = "prod-platform"
  cidr = "10.20.0.0/16"

  azs             = ["us-east-1a", "us-east-1b", "us-east-1c"]
  public_subnets  = ["10.20.1.0/24", "10.20.2.0/24", "10.20.3.0/24"]
  private_subnets = ["10.20.101.0/24", "10.20.102.0/24", "10.20.103.0/24"]

  # High availability: one NAT Gateway per AZ.
  enable_nat_gateway = true
  single_nat_gateway = false

  # Audit all network traffic to CloudWatch Logs.
  enable_flow_log           = true
  flow_log_destination_type = "cloud-watch-logs"

  tags = {
    Environment = "production"
    Team        = "platform"
    ManagedBy   = "terraform"
  }
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = module.vpc.vpc_id
}

output "private_subnet_ids" {
  description = "Private subnet IDs (use these for EKS/ECS workloads)"
  value       = module.vpc.private_subnet_ids
}

output "public_subnet_ids" {
  description = "Public subnet IDs (use these for load balancers)"
  value       = module.vpc.public_subnet_ids
}

output "nat_gateway_public_ips" {
  description = "Public IPs of the NAT Gateways (allowlist these for egress)"
  value       = module.vpc.nat_gateway_public_ips
}
