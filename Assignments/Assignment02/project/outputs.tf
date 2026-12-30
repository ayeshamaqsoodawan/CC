output "nginx_public_ip" {
  description = "Public IP of Nginx reverse proxy"
  value       = module.nginx_server.public_ip
}

output "nginx_instance_id" {
  description = "Nginx EC2 instance ID"
  value       = module.nginx_server.instance_id
}

output "backend_public_ips" {
  description = "Public IPs of backend servers"
  value = {
    for name, server in module.backend_servers :
    name => server.public_ip
  }
}

output "backend_private_ips" {
  description = "Private IPs of backend servers"
  value = {
    for name, server in module.backend_servers :
    name => server.private_ip
  }
}

output "backend_instance_ids" {
  description = "EC2 instance IDs of backend servers"
  value = {
    for name, server in module.backend_servers :
    name => server.instance_id
  }
}

output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = module.networking.public_subnet_id
}
