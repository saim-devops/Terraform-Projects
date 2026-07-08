# Public Network ACL
resource "aws_network_acl" "public_nacl" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "${var.proj}-${var.env}-public-nacl"
  }
}

# Allow HTTP
resource "aws_network_acl_rule" "public_http_in" {
  network_acl_id = aws_network_acl.public_nacl.id
  rule_number    = 100
  egress         = false
  protocol       = "tcp"
  rule_action    = "allow"

  cidr_block = "0.0.0.0/0"
  from_port  = 80
  to_port    = 80
}

# Allow HTTPS
resource "aws_network_acl_rule" "public_https_in" {
  network_acl_id = aws_network_acl.public_nacl.id
  rule_number    = 110
  egress         = false
  protocol       = "tcp"
  rule_action    = "allow"

  cidr_block = "0.0.0.0/0"
  from_port  = 443
  to_port    = 443
}

# Allow SSH
resource "aws_network_acl_rule" "public_ssh_in" {
  network_acl_id = aws_network_acl.public_nacl.id
  rule_number    = 120
  egress         = false
  protocol       = "tcp"
  rule_action    = "allow"

  cidr_block = "0.0.0.0/0"
  from_port  = 22
  to_port    = 22
}

# Allow all outbound traffic
resource "aws_network_acl_rule" "public_all_out" {
  network_acl_id = aws_network_acl.public_nacl.id
  rule_number    = 100
  egress         = true
  protocol       = "-1"
  rule_action    = "allow"

  cidr_block = "0.0.0.0/0"
}

# Associate with Public Subnets
resource "aws_network_acl_association" "public_subnet_1" {
  count = length(data.aws_availability_zones.availability.names)

  subnet_id      = aws_subnet.public[count.index].id
  network_acl_id = aws_network_acl.public_nacl.id
}