# Lab 1 Outputs
output "lab1_vpc_id" {
  description = "ID of the VPC"
  value       = var.enable_lab1 ? module.lab1[0].vpc_id : null
}

output "lab1_vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = var.enable_lab1 ? module.lab1[0].vpc_cidr : null
}

output "lab1_public_subnet_a_id" {
  description = "ID of public subnet A"
  value       = var.enable_lab1 ? module.lab1[0].public_subnet_a_id : null
}

# output "lab1_public_subnet_b_id" {
#   description = "ID of public subnet B"
#   value       = var.enable_lab1 ? module.lab1[0].public_subnet_b_id : null
# }

output "lab1_internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = var.enable_lab1 ? module.lab1[0].internet_gateway_id : null
}

output "lab1_public_route_table_id" {
  description = "ID of the public route table"
  value       = var.enable_lab1 ? module.lab1[0].public_route_table_id : null
}

output "lab1_network_acl_id" {
  description = "ID of the public network ACL"
  value       = var.enable_lab1 ? module.lab1[0].network_acl_id : null
}

