resource "aws_security_group" "sec-grp" {
    vpc_id = aws_vpc.main_vpc.id
    name =  "${var.proj}-${var.env}-sec-grp"   

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "for SSH"
    }

        ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "for HTTP"
    }

        ingress {
        from_port = 443
        to_port = 443
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "for HTTPS"
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "all ports allowed"
    }

    tags = {
      Name = "${var.proj}-${var.env}-sg"
    }
}