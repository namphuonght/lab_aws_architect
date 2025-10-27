variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_a_cidr" {
  description = "CIDR block for public subnet A"
  type        = string
  default     = "10.0.0.0/20"
}

variable "public_subnet_b_cidr" {
  description = "CIDR block for public subnet B"
  type        = string
  default     = "10.0.16.0/20"
}

variable "private_subnet_b_cidr" {
  description = "CIDR block for private subnet B"
  type        = string
  default     = "10.0.32.0/20"
}

variable "security_group_web_server_name" {
  description = "Name of the security group"
  type        = string
  default     = "lab-architect-sg-web-server"
}

variable "security_group_rds_name" {
  description = "Name of the security group"
  type        = string
  default     = "lab-architect-sg-rds"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "Name of the key pair"
  type        = string
  default     = "lab"
}

variable "public_key" {
  description = "Public key for SSH access. Generate with: ssh-keygen -t rsa -b 2048 -f ~/.ssh/lab"
  type        = string
  default     = ""
}

variable "instance_name_1" {
  description = "Name tag for EC2 instance"
  type        = string
  default     = "lab-architect-web-server"
}

variable "instance_name_2" {
  description = "Name tag for EC2 instance"
  type        = string
  default     = "lab-architect-web-front-2"
}

variable "certificate_domain" {
  description = "Domain name for ACM certificate (e.g., example.com or *.example.com)"
  type        = string
  default     = "labphuong.click"
}

variable "domain_name" {
  description = "Route53 hosted zone domain name"
  type        = string
  default     = "labphuong.click"
}

variable "subdomain_name" {
  description = "Subdomain name for A record (empty for root domain, e.g., 'www' for www.labphuong.click)"
  type        = string
  default     = ""
}