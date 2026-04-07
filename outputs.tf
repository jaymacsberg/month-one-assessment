output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.techcorp.id
}

output "load_balancer_dns_name" {
  description = "DNS name of the application load balancer"
  value       = aws_lb.web.dns_name
}

output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = aws_eip.bastion.public_ip
}

output "web_private_ips" {
  description = "Private IPs of the web servers"
  value       = [aws_instance.web_1.private_ip, aws_instance.web_2.private_ip]
}

output "db_private_ip" {
  description = "Private IP of the database server"
  value       = aws_instance.db.private_ip
}
