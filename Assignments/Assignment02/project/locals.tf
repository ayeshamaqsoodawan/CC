data "http" "my_ip" {
  url = "https://icanhazip.com"
}

locals {
  my_ip = "${chomp(data.http.my_ip.response_body)}/32"

  common_tags = {
    Project     = "Assignment-2"
    Environment = var.env_prefix
    ManagedBy   = "Terraform"
  }

  backend_servers = {
    for server in var.backend_servers : server.name => server
  }
}
