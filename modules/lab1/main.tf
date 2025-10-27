# VPC
resource "aws_vpc" "lab_architect_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "lab-architect-vpc"
  }
}

# Internet Gateway
resource "aws_internet_gateway" "lab_architect_gateway" {
  vpc_id = aws_vpc.lab_architect_vpc.id

  tags = {
    Name = "lab-architect-gateway"
  }
}

# Public Subnets
resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.lab_architect_vpc.id
  cidr_block              = var.public_subnet_a_cidr
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "lab-architect-engine-public-a"
  }
}

# Private Subnet
resource "aws_subnet" "private_b" {
  vpc_id                  = aws_vpc.lab_architect_vpc.id
  cidr_block              = var.private_subnet_b_cidr
  availability_zone       = "${var.aws_region}b"
  map_public_ip_on_launch = false

  tags = {
    Name = "lab-architect-engine-private-b"
  }
}

# Elastic IP for NAT Gateway
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Name = "lab-architect-nat-eip"
  }

  depends_on = [aws_internet_gateway.lab_architect_gateway]
}

# NAT Gateway (đặt trong public subnet)
resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_a.id

  tags = {
    Name = "lab-architect-nat-gateway"
  }

  depends_on = [aws_internet_gateway.lab_architect_gateway]
}

# Public Route Table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.lab_architect_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.lab_architect_gateway.id
  }

  tags = {
    Name = "lab-architect-route-public"
  }
}

# Route Table Associations
resource "aws_route_table_association" "public_a" {
  subnet_id      = aws_subnet.public_a.id
  route_table_id = aws_route_table.public.id
}

# Private Route Table
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.lab_architect_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.main.id
  }

  tags = {
    Name = "lab-architect-route-private"
  }
}

# Private Route Table Association
resource "aws_route_table_association" "private_b" {
  subnet_id      = aws_subnet.private_b.id
  route_table_id = aws_route_table.private.id
}

# Network ACL for Public Subnets
resource "aws_network_acl" "public" {
  vpc_id = aws_vpc.lab_architect_vpc.id

  subnet_ids = [
    aws_subnet.public_a.id
  ]

  # Inbound Rules
  # ingress {
  #   protocol   = "tcp"
  #   rule_no    = 110
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 443
  #   to_port    = 443
  # }

  ingress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 22
    to_port    = 22
  }

  ingress {
    protocol   = "tcp"
    rule_no    = 110
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 80
    to_port    = 80
  }

  ingress {
    protocol   = "tcp"
    rule_no    = 120
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 443
    to_port    = 443
  }

  ingress {
    protocol   = "tcp"
    rule_no    = 130
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 32768
    to_port    = 65535
  }

  # Outbound Rules
  egress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 80
    to_port    = 80
  }

  egress {
    protocol   = "tcp"
    rule_no    = 110
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 443
    to_port    = 443
  }

  egress {
    protocol   = "tcp"
    rule_no    = 120
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 3306
    to_port    = 3306
  }

  egress {
    protocol   = "tcp"
    rule_no    = 130
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 32768
    to_port    = 65535
  }

  # egress {
  #   protocol   = "tcp"
  #   rule_no    = 120
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 0
  #   to_port    = 65535
  # }

  tags = {
    Name = "lab-architect-acl-public"
  }
}

resource "aws_network_acl" "private" {
  vpc_id = aws_vpc.lab_architect_vpc.id

  subnet_ids = [
    aws_subnet.private_b.id
  ]

  # Inbound Rules
  # ingress {
  #   protocol   = "tcp"
  #   rule_no    = 110
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 443
  #   to_port    = 443
  # }

  ingress {
    protocol   = "tcp"
    rule_no    = 100
    action     = "allow"
    cidr_block = "10.0.0.0/20"
    from_port  = 3306
    to_port    = 3306
  }

  # ingress {
  #   protocol   = "tcp"
  #   rule_no    = 110
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 80
  #   to_port    = 80
  # }

  # ingress {
  #   protocol   = "tcp"
  #   rule_no    = 120
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 443
  #   to_port    = 443
  # }

  # ingress {
  #   protocol   = "tcp"
  #   rule_no    = 130
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 32768
  #   to_port    = 65535
  # }

  # Outbound Rules
  # egress {
  #   protocol   = "tcp"
  #   rule_no    = 100
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 80
  #   to_port    = 80
  # }

  # egress {
  #   protocol   = "tcp"
  #   rule_no    = 110
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 443
  #   to_port    = 443
  # }

  egress {
    protocol   = "tcp"
    rule_no    = 120
    action     = "allow"
    cidr_block = "10.0.0.0/20"
    from_port  = 32768
    to_port    = 65535
  }

  # egress {
  #   protocol   = "tcp"
  #   rule_no    = 120
  #   action     = "allow"
  #   cidr_block = "0.0.0.0/0"
  #   from_port  = 0
  #   to_port    = 65535
  # }

  tags = {
    Name = "lab-architect-acl-private"
  }
}

# Security Group
resource "aws_security_group" "sg_web_server" {
  name        = var.security_group_web_server_name
  description = "Security group for web server"
  vpc_id      = aws_vpc.lab_architect_vpc.id

  # Inbound Rules
  # ingress {
  #   description = "HTTPS"
  #   from_port   = 443
  #   to_port     = 443
  #   protocol    = "tcp"
  #   cidr_blocks = ["0.0.0.0/0"]
  # }

  # ingress {
  #   description = "HTTP"
  #   from_port   = 80
  #   to_port     = 80
  #   protocol    = "tcp"
  #   cidr_blocks = ["0.0.0.0/0"]
  # }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound Rules - Empty (no egress rules)
  # egress = []
  # egress {
  #   description = "All Traffic"
  #   from_port   = 0
  #   to_port     = 0
  #   protocol    = "-1"
  #   cidr_blocks = ["0.0.0.0/0"]
  # }
  egress {
    description = "Mysql"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.security_group_web_server_name
  }
}

resource "aws_security_group" "sg_rds" {
  name        = var.security_group_rds_name
  description = "Security group for rds"
  vpc_id      = aws_vpc.lab_architect_vpc.id

  # Inbound Rules
  # ingress {
  #   description = "HTTPS"
  #   from_port   = 443
  #   to_port     = 443
  #   protocol    = "tcp"
  #   cidr_blocks = ["0.0.0.0/0"]
  # }

  ingress {
    description     = "My SQL"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.sg_web_server.id]
  }

  # ingress {
  #   description = "SSH"
  #   from_port   = 22
  #   to_port     = 22
  #   protocol    = "tcp"
  #   cidr_blocks = ["0.0.0.0/0"]
  # }

  # Outbound Rules - Empty (no egress rules)
  egress = []
  # egress {
  #   description = "HTTP"
  #   from_port   = 80
  #   to_port     = 80
  #   protocol    = "tcp"
  #   cidr_blocks = ["0.0.0.0/0"]
  # }

  # egress {
  #   description = "HTTPS"
  #   from_port   = 443
  #   to_port     = 443
  #   protocol    = "tcp"
  #   cidr_blocks = ["0.0.0.0/0"]
  # }

  tags = {
    Name = var.security_group_rds_name
  }
}

# Key Pair
resource "aws_key_pair" "lab" {
  key_name   = var.key_pair_name
  public_key = var.public_key

  tags = {
    Name = var.key_pair_name
  }
}

# Get latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

# EC2 Instance
resource "aws_instance" "web_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.lab.key_name
  subnet_id              = aws_subnet.public_a.id
  vpc_security_group_ids = [aws_security_group.sg_web_server.id]

  tenancy                              = "default"
  disable_api_termination              = true
  instance_initiated_shutdown_behavior = "stop"

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 10
    delete_on_termination = true
    encrypted             = false
  }

  user_data = <<-EOF
            #!/bin/bash
            yum update -y
            yum install -y httpd php unzip telnet
            systemctl start httpd
            systemctl enable httpd
            cd /var/www/html
            wget https://us-west-2-aws-training.s3.amazonaws.com/awsu-spl/spl03-working-elb/static/examplefiles-elb.zip
            unzip examplefiles-elb.zip
            systemctl restart httpd
            EOF

  tags = {
    Name = var.instance_name_1
  }
}

# resource "aws_instance" "web_front_2" {
#   ami                    = data.aws_ami.amazon_linux.id
#   instance_type          = var.instance_type
#   key_name               = aws_key_pair.lab.key_name
#   subnet_id              = aws_subnet.public_b.id
#   vpc_security_group_ids = [aws_security_group.sg_ec2.id]

#   tenancy                              = "default"
#   disable_api_termination              = true
#   instance_initiated_shutdown_behavior = "stop"

#   root_block_device {
#     volume_type           = "gp3"
#     volume_size           = 10
#     delete_on_termination = true
#     encrypted             = false
#   }

#   user_data = <<-EOF
#             #!/bin/bash
#             yum update -y
#             yum install -y httpd php unzip telnet
#             systemctl start httpd
#             systemctl enable httpd
#             cd /var/www/html
#             wget https://us-west-2-aws-training.s3.amazonaws.com/awsu-spl/spl03-working-elb/static/examplefiles-elb.zip
#             unzip examplefiles-elb.zip
#             systemctl restart httpd
#             EOF

#   tags = {
#     Name = var.instance_name_2
#   }
# }

# Target Group
# resource "aws_lb_target_group" "front" {
#   name     = "lab-architect-alb-tgp-front"
#   port     = 80
#   protocol = "HTTP"
#   vpc_id   = aws_vpc.lab_architect_vpc.id

#   target_type = "instance"

#   health_check {
#     enabled             = true
#     healthy_threshold   = 5
#     unhealthy_threshold = 3
#     timeout             = 5
#     interval            = 20
#     path                = "/"
#     protocol            = "HTTP"
#     port                = "80"
#     matcher             = "200"
#   }

#   deregistration_delay = 300

#   stickiness {
#     enabled = false
#     type    = "lb_cookie"
#   }

#   tags = {
#     Name = "lab-architect-alb-tgp-front"
#   }
# }

# # Target Group Attachments
# resource "aws_lb_target_group_attachment" "web_front_1" {
#   target_group_arn = aws_lb_target_group.front.arn
#   target_id        = aws_instance.web_front_1.id
#   port             = 80
# }

# resource "aws_lb_target_group_attachment" "web_front_2" {
#   target_group_arn = aws_lb_target_group.front.arn
#   target_id        = aws_instance.web_front_2.id
#   port             = 80
# }

# # Application Load Balancer
# resource "aws_lb" "front" {
#   name               = "lab-architect-alb-front"
#   internal           = false
#   load_balancer_type = "application"
#   security_groups    = [aws_security_group.sg_elb.id]
#   subnets            = [aws_subnet.public_a.id, aws_subnet.public_b.id]

#   enable_deletion_protection = false
#   enable_http2               = true

#   idle_timeout    = 60
#   ip_address_type = "ipv4"

#   tags = {
#     Name = "lab-architect-alb-front"
#   }
# }

# # ALB Listener - HTTP
# resource "aws_lb_listener" "http" {
#   load_balancer_arn = aws_lb.front.arn
#   port              = "80"
#   protocol          = "HTTP"

#   default_action {
#     type             = "forward"
#     target_group_arn = aws_lb_target_group.front.arn
#   }
# }

# data "aws_acm_certificate" "issued" {
#   domain   = var.certificate_domain
#   statuses = ["ISSUED"]
#   most_recent = true
# }

# # ALB Listener - HTTPS
# resource "aws_lb_listener" "https" {
#   load_balancer_arn = aws_lb.front.arn
#   port              = "443"
#   protocol          = "HTTPS"
#   ssl_policy        = "ELBSecurityPolicy-2016-08"
#   certificate_arn   = data.aws_acm_certificate.issued.arn

#   default_action {
#     type             = "forward"
#     target_group_arn = aws_lb_target_group.front.arn
#   }
# }

# # Get existing Route53 Hosted Zone
# data "aws_route53_zone" "main" {
#   name         = var.domain_name
#   private_zone = false
# }

# # Route53 A Record - Alias to ALB
# resource "aws_route53_record" "alb" {
#   zone_id = data.aws_route53_zone.main.zone_id
#   name    = var.subdomain_name != "" ? "${var.subdomain_name}.${var.domain_name}" : var.domain_name
#   type    = "A"

#   alias {
#     name                   = aws_lb.front.dns_name
#     zone_id                = aws_lb.front.zone_id
#     evaluate_target_health = true
#   }
# }

# # Create AMI from EC2 web_front_1
# resource "aws_ami_from_instance" "web_front_1" {
#   name               = "lab-architect-web-front-1-ami-${formatdate("YYYY-MM-DD-hhmm", timestamp())}"
#   source_instance_id = aws_instance.web_front_1.id
#   snapshot_without_reboot = true

#   tags = {
#     Name = "lab-architect-web-front-1-ami"
#     CreatedFrom = aws_instance.web_front_1.id
#     CreatedAt = timestamp()
#   }

#   lifecycle {
#     ignore_changes = [name, tags["CreatedAt"]]
#   }
# }

