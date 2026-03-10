output "sg_bastion_id" {
  description = "Security Group ID for the bastion"
  value       = aws_security_group.bastion.id
}

output "sg_private_ec2_id" {
  description = "Security Group ID for the private EC2"
  value       = aws_security_group.private_ec2.id
}

