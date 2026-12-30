terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    http = {
      source  = "hashicorp/http"
      version = "~> 3.4"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

provider "http" {}

# Create the main VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(local.common_tags, {
    Name = "${var.env_prefix}-vpc"
  })
}

# Networking module
module "networking" {
  source = "./modules/networking"

  vpc_id                 = aws_vpc.main.id
  default_route_table_id = aws_vpc.main.default_route_table_id
  subnet_cidr_block      = var.subnet_cidr_block
  availability_zone      = var.availability_zone
  env_prefix             = var.env_prefix
  tags                   = local.common_tags
}

# Security module
module "security" {
  source = "./modules/security"

  vpc_id     = aws_vpc.main.id
  env_prefix = var.env_prefix
  my_ip      = local.my_ip
  tags       = local.common_tags
}

# Nginx proxy server
module "nginx_server" {
  source = "./modules/webserver"

  server_name       = "nginx-proxy"
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.nginx_security_group_id
  public_key        = var.public_key
  user_data         = file("${path.module}/scripts/nginx-setup.sh")
  tags              = local.common_tags
}

# Three Apache backend servers
module "backend_servers" {
  source   = "./modules/webserver"
  for_each = local.backend_servers

  server_name       = each.key
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.backend_security_group_id
  public_key        = var.public_key
  user_data         = file("${path.module}/scripts/apache-setup.sh")
  tags = merge(local.common_tags, {
    Role = each.value.role
  })
}
