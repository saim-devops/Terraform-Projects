resource "aws_vpc" "main_vpc" {
    cidr_block = var.cidr-block
    enable_dns_hostnames = true
    enable_dns_support = true

    tags = {
      Name = "${var.proj-name}-${var.env-name}-vpc"
    }
}

resource "aws_subnet" "public" {
    count = length(data.aws_availability_zones.available.name)

    vpc_id = aws_vpc.main_vpc.id
    cidr_block = var.public_subnet_cidrs[count.index]
    availability_zone = data.aws_availability_zones.available.name[count.index]
    map_public_ip_on_launch = true

    tags = {
      Name = "${var.proj-name}-${var.env-name}-public-subnet${count.index + 1}"
      type = "Public"
    }
}

resource "aws_subnet" "private" {
    count = length(data.aws_availability_zones.available.names)

    vpc_id = aws_vpc.main_vpc.id
    cidr_block = var.private_subnet_cidrs[count.index]
    availability_zone = data.aws_availability_zones.available.names[count.index]

    tags = {
        Name = "${var.proj-name}-${var.env-name}-private-subnet${count.index + 1}"
        Type =  "Private"
    }  
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main_vpc.id

    tags = {
      Name = "${var.proj-name}-${var.env-name}-igw"
    } 
}

resource "aws_route_table" "public-rt" {
    vpc_id = aws_vpc.main_vpc.id
    route = {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = {
      Name = "${var.proj-name}-${var.env-name}-public-rt"
  }  
}

resource "aws_route_table" "private-rt" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = "${var.proj-name}-${var.env-name}-private-rt"
  }
}

resource "aws_route_table_association" "public-rt-association" {
    count = length(aws_subnet.public)

    subnet_id = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.public-rt.id
}

resource "aws_route_table_association" "private-rt-association" {
    count = length(aws_subnet.private)

    subnet_id = aws_subnet.private[count.index].id
    route_table_id = aws_route_table.private-rt.id
  
}