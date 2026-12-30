resource "aws_key_pair" "server" {
  key_name   = "${var.server_name}-key"
  public_key = file(pathexpand(var.public_key))

  tags = merge(var.tags, {
    Name = "${var.server_name}-key"
  })
}

resource "aws_instance" "server" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = aws_key_pair.server.key_name
  associate_public_ip_address = true
  user_data                   = var.user_data

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = merge(var.tags, {
    Name = var.server_name
  })
}
