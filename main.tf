data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

data "http" "my_ip" {
  url = "https://checkip.amazonaws.com/"
}

resource "aws_key_pair" "deployer" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}

resource "aws_security_group" "ssh" {
  name        = "${var.name}-sg"
  description = "Allow SSH"
  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["${trimspace(data.http.my_ip.response_body)}/32"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


resource "aws_instance" "Devops_class" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.deployer.key_name
  vpc_security_group_ids = [aws_security_group.ssh.id]
  tags = {
    Name = var.name
  }
}

resource "aws_ebs_volume" "data" {
  count             = var.create_ebs ? 1 : 0
  availability_zone = aws_instance.web.availability_zone
  size              = var.ebs_size
  type              = var.ebs_type
  tags = {
    Name = "${var.name}-data"
  }
}

resource "aws_volume_attachment" "data_attach" {
  count        = var.create_ebs ? 1 : 0
  device_name  = var.ebs_device_name
  volume_id    = aws_ebs_volume.data[0].id
  instance_id  = aws_instance.web.id
  force_detach = false
}