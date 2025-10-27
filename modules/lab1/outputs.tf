output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.lab_architect_vpc.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.lab_architect_vpc.cidr_block
}

output "public_subnet_a_id" {
  description = "ID of public subnet A"
  value       = aws_subnet.public_a.id
}

output "private_subnet_b_id" {
  description = "ID of private subnet B"
  value       = aws_subnet.private_b.id
}

output "nat_gateway_id" {
  description = "ID of the NAT Gateway"
  value       = aws_nat_gateway.main.id
}

output "nat_eip" {
  description = "Elastic IP of the NAT Gateway"
  value       = aws_eip.nat.public_ip
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.lab_architect_gateway.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}

output "network_acl_id" {
  description = "ID of the public network ACL"
  value       = aws_network_acl.public.id
}

# output "security_group_ec2_id" {
#   description = "ID of the security group"
#   value       = aws_security_group.sg_ec2.id
# }

# output "instance_id_1" {
#   description = "ID of the EC2 instance"
#   value       = aws_instance.web_front_1.id
# }

# output "instance_public_ip_1" {
#   description = "Public IP of the EC2 instance"
#   value       = aws_instance.web_front_1.public_ip
# }

# output "instance_public_dns_1" {
#   description = "Public DNS of the EC2 instance"
#   value       = aws_instance.web_front_1.public_dns
# }

# output "instance_id_2" {
#   description = "ID of the EC2 instance"
#   value       = aws_instance.web_front_2.id
# }

# output "instance_public_ip_2" {
#   description = "Public IP of the EC2 instance"
#   value       = aws_instance.web_front_2.public_ip
# }

# output "instance_public_dns_2" {
#   description = "Public DNS of the EC2 instance"
#   value       = aws_instance.web_front_2.public_dns
# }

# output "alb_dns_name" {
#   description = "DNS name of the Application Load Balancer"
#   value       = aws_lb.front.dns_name
# }

# output "alb_arn" {
#   description = "ARN of the Application Load Balancer"
#   value       = aws_lb.front.arn
# }

# output "target_group_arn" {
#   description = "ARN of the Target Group"
#   value       = aws_lb_target_group.front.arn
# }

# output "alb_url" {
#   description = "URL to access the Application Load Balancer"
#   value       = "http://${aws_lb.front.dns_name}"
# }

# output "route53_record_name" {
#   description = "Route53 A record name"
#   value       = aws_route53_record.alb.name
# }

# output "route53_record_fqdn" {
#   description = "Route53 A record FQDN"
#   value       = aws_route53_record.alb.fqdn
# }

# output "website_url" {
#   description = "Website URL via custom domain"
#   value       = "https://${aws_route53_record.alb.fqdn}"
# }

# output "ami_id" {
#   description = "ID of the created AMI from web_front_1"
#   value       = aws_ami_from_instance.web_front_1.id
# }

# output "ami_name" {
#   description = "Name of the created AMI"
#   value       = aws_ami_from_instance.web_front_1.name
# }
