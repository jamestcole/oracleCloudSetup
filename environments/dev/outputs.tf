# Networking outputs
output "vcn_id" {
  description = "ID of the VCN"
  value       = module.networking.vcn_id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = module.networking.public_subnet_id
}

#output "private_subnet_id" {
#  description = "ID of the private subnet"
#  value       = module.networking.private_subnet_id
#}

# Compute outputs
output "instance_id" {
  description = "ID of the compute instance"
  value       = module.compute.instance_id
}

output "instance_public_ip" {
  description = "Public IP of the compute instance"
  value       = module.compute.instance_public_ip
}

output "instance_private_ip" {
  description = "Private IP of the compute instance"
  value       = module.compute.instance_private_ip
}

# Environment info
output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "region" {
  description = "OCI region"
  value       = var.region
}
