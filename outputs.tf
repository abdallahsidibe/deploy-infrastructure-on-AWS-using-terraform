output "bastion_public_ip" {
  description = "Public IP of the bastion host"
  value       = module.compute.bastion_public_ip
}

output "private_instance_private_ip" {
  description = "Private IP address of the target instance"
  value       = module.compute.private_instance_private_ip
}
