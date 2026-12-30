
output "nginx_sg_id" {
  description = "Security Group ID of Nginx server"
  value       = aws_security_group.nginx_sg.id
}

output "backend_sg_id" {
  description = "Security Group ID of backend servers"
  value       = aws_security_group.backend_sg.id
}
