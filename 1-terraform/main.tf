resource "aws_instance" "server" {
  ami             = local.instance_ami
  instance_type   = local.instance_type
  key_name        = var.key-name
  security_groups = var.my-terraform-sg
  tags = {
    Name = "${local.first_name}-${local.second_name}-${local.third_name}"
  }
}

