variable "region" {
  description = "AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Project/name prefix for tagging and resource names"
  type        = string
  default     = "bastion-challenge"
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "my_ip" {
  description = "Your current public IP address (without /32). Example: 203.0.113.5"
  type        = string
}

variable "ssh_key_pair_name" {
  description = "An existing AWS key pair name to use for instances (optional if ssh_public_key is provided)"
  type        = string
  default     = null
}

variable "ssh_public_key" {
  description = "Your SSH public key content to create a key pair (optional if ssh_key_pair_name is provided)"
  type        = string
  default     = null
}

variable "bastion_instance_type" {
  description = "Instance type for the bastion host"
  type        = string
  default     = "t3.micro"
}

variable "private_instance_type" {
  description = "Instance type for the private EC2"
  type        = string
  default     = "t3.micro"
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}
