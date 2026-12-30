variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-southeast-1"
}

variable "availability_zone" {
  description = "Availability zone for deployment"
  type        = string
  default     = "ap-southeast-1a"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
  default     = "ami-05266976ec8b353b8"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.10.0/24"
}

variable "env_prefix" {
  description = "Prefix for resource names"
  type        = string
  default     = "cc-a02"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "public_key" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "backend_servers" {
  description = "Backend web servers"
  type = list(object({
    name = string
    role = string
  }))
  default = [
    { name = "web-1", role = "primary" },
    { name = "web-2", role = "primary" },
    { name = "web-3", role = "backup" }
  ]
}
