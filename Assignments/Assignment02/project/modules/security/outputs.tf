output "nginx_security_group_id" {
  description = "Security group ID for Nginx"
  value       = aws_security_group.nginx.id
}

output "backend_security_group_id" {
  description = "Security group ID for backend servers"
  value       = aws_security_group.backend.id
}
