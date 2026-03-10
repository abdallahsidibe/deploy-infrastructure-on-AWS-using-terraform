# Security Groups module

# SG for Bastion: allow SSH from my IP only
resource "aws_security_group" "bastion" {
  name        = "${var.name}-sg-bastion"
  description = "Allow SSH from maintainer public IP"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["${var.my_ip}/32"]
  }

  egress {
    description = "All egress"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.name}-sg-bastion"
  })
}

# SG for private EC2: allow SSH only from bastion SG (ID based)
resource "aws_security_group" "private_ec2" {
  name        = "${var.name}-sg-private-ec2"
  description = "Allow SSH only from Bastion SG"
  vpc_id      = var.vpc_id

  egress {
    description = "All egress"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.name}-sg-private-ec2"
  })
}

# Explicit rule tying private EC2 SG to bastion SG
resource "aws_security_group_rule" "private_ssh_from_bastion" {
  type                     = "ingress"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  security_group_id        = aws_security_group.private_ec2.id
  source_security_group_id = aws_security_group.bastion.id
  description              = "Allow SSH from Bastion SG"
}
