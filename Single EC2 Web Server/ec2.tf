data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "my-ec2" {
    key_name = var.ssh-key
    security_groups = ["aws_security_group.sec-grp.name"]
    instance_type = var.inst-type
    ami = data.aws_ami.ubuntu.id
    user_data = file("userdata.sh")

    subnet_id = aws_subnet.public[0].id
    root_block_device {
      volume_size = 20
      volume_type = "gp3"
      delete_on_termination = true
    }

    tags = {
      Name = "${var.proj-name}-${var.env-name}-ec2"
    }
  
}