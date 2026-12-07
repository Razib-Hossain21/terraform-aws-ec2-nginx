output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.nginx_web_server.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.nginx_web_server.private_ip
}

output "ssh_login_command" {
  description = "SSH command to connect to the EC2 instance"
  value       = "ssh -i tf-demo-key.pem ubuntu@${aws_instance.nginx_web_server.public_ip}"
}
