variable "vpc_id" {
  description = "VPC ID for security groups"
  type        = string
}

variable "env_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "my_ip" {
  description = "Public IP address of the Codespace"
  type        = string
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}
