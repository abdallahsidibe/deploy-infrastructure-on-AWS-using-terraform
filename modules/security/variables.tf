variable "name" {
  description = "Name/prefix for security resources"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC where security groups will be created"
  type        = string
}

variable "my_ip" {
  description = "Your public IP (without /32). Example: 203.0.113.5"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
