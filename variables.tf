variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

# Lab selection variables
variable "enable_lab1" {
  description = "Enable Lab 1 - VPC Architecture"
  type        = bool
  default     = true
}

variable "enable_lab2" {
  description = "Enable Lab 2 - VPC with EC2 and Security Group"
  type        = bool
  default     = false
}

# Lab 2 specific variables
variable "lab_public_key" {
  description = "Public key for Lab 2 SSH access. Generate with: ssh-keygen -t rsa -b 2048 -f ~/.ssh/lab"
  type        = string
  default     = ""
}
