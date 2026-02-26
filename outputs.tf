output "alb_dns_name" {
  value       = aws_lb.alb.dns_name
  description = "Public DNS of the Application Load Balancer"
}

output "vpc_id" {
  value = aws_vpc.this.id
}

output "public_subnet_ids" {
  value = [for s in aws_subnet.public : s.id]
}

output "private_subnet_ids" {
  value = [for s in aws_subnet.private : s.id]
}