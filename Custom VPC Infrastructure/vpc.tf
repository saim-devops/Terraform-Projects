resource "aws_vpc" "main_vpc" {
  cidr_block = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support = true

  tags = {
    Name = "${var.proj}-${var.env}-vpc"
  }
}

resource "aws_subnet" "public" {
    count = length(data.aws_availability_zones.availability.names)

    vpc_id = aws_vpc.main_vpc.id
    cidr_block = var.public_cidr[count.index]
    availability_zone = data.aws_availability_zone.availability.names[count.index]
    map_public_ip_on_launch = true

    tags = {
       Name = "${var.proj}-${var.env}-public-subnet${count.index + 1}"   
    }
}

resource "aws_subnet" "private" {
    count = length(data.aws_availability_zones.availability.names)
    vpc_id = aws_vpc.main_vpc.id
    cidr_block = var.private_cidr[count.index]
    availability_zone = data.aws_availability_zone.availability.names[count.index]

    tags = {
        Name = "${var.proj}-${var.env}-private-subnet${count.index + 1}"        
    }
  
}

resource "aws_eip" "nat_eip" {
    domain = "vpc"

    tags = {
        Name = "${var.proj}-${var.env}-eip"       
    }
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main_vpc.vpc_id

    tags = {
        Name = "${var.proj}-${var.env}-igw"       
    }
}

resource "aws_nat_gateway" "nat" {
    allocation_id = aws_eip.nat_eip.id
    subnet_id = aws_subnet.public[0].id

    tags = {
        Name = "${var.proj}-${var.env}-nat"       
    }
    depends_on = [ aws_internet_gateway.igw ]
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main_vpc.id

  route = {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = {
        Name = "${var.proj}-${var.env}-public-rt"   
  }
}

resource "aws_route_table" "private_rt" {
    vpc_id = aws_vpc.main_vpc.id

  tags = {
        Name = "${var.proj}-${var.env}-private-rt"   
  }
}

resource "aws_route_table_association" "public-rt-ass" {
  count = length(aws_subnet.public)

  subnet_id = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public_rt.id

}

resource "aws_route_table_association" "private-rt-ass" {
    count = length(aws_subnet.private)

    subnet_id = aws_subnet.private[count.index].id
    route_table_id = aws_route_table.private_rt
}