# Instance BASTION (Public)
resource "aws_instance" "bastion" {
  ami                         = "ami-05024c2628f651b80" # Amazon Linux 2 en us-east-1
  instance_type               = "t2.micro"
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [var.sg_bastion_id]
  associate_public_ip_address = true
  key_name                    = "vockey"

  tags = { Name = "Bastion-Host" }
}

# Instance PRIVÉE
resource "aws_instance" "private" {
  ami                         = "ami-05024c2628f651b80" # Même AMI pour us-east-1
  instance_type               = "t2.micro"
  subnet_id                   = var.private_subnet_id
  vpc_security_group_ids      = [var.sg_private_ec2_id]
  key_name                    = "vockey"

  tags = { Name = "Private-App" }
}

# pour voir l'ami
# aws ec2 describe-images \
# --owners amazon \
# --filters "Name=name,Values=amzn2-ami-hvm-2.0.*-x86_64-gp2" \
# --query 'sort_by(Images, &CreationDate)[-1].[CreationDate, ImageId, Name]' \
# --output table
