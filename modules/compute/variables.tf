variable "name" {
  description = "Name/prefix for compute resources"
  type        = string
}

variable "public_subnet_id" {
  description = "ID of the public subnet for bastion"
  type        = string
}

variable "private_subnet_id" {
  description = "ID of the private subnet for target EC2"
  type        = string
}

variable "sg_bastion_id" {
  description = "Security Group ID for the bastion"
  type        = string
}

variable "sg_private_ec2_id" {
  description = "Security Group ID for the private EC2"
  type        = string
}

variable "ssh_key_pair_name" {
  description = "Existing AWS key pair name to use (optional)"
  type        = string
  default     = null
}

variable "ssh_public_key" {
  description = "SSH public key content to create a key pair (optional if ssh_key_pair_name is provided)"
  type        = string
  default     = null
}

variable "bastion_instance_type" {
  description = "Instance type for bastion"
  type        = string
}

variable "private_instance_type" {
  description = "Instance type for private EC2"
  type        = string
}

variable "tags" {
  description = "Tags to apply to instances"
  type        = map(string)
  default     = {}
}
