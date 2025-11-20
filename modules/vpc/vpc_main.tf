resource "aws_vpc" "vpc_main" {
    cidr_block = var.vpc_cidr
    enable_dns_support = true
    enable_dns_hostnames = true

    tags = {
    Name = "${var.project_name}-vpc"
  }
  
}

resource "aws_subnet" "public_subnet" {
    count = length(var.public_subnet_cidrs)
    vpc_id = aws_vpc.vpc_main.id
    cidr_block = var.public_subnet_cidrs[count.index]
    map_public_ip_on_launch = true
    availability_zone = var.availability_zones[count.index]

     tags = {
    Name = "${var.project_name}-public-${count.index + 1}"
  }
  
}


resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.vpc_main.id

     tags = {
    Name = "${var.project_name}-igw"
  }
  
}

resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.vpc_main.id

    tags = {
    Name = "${var.project_name}-public-rt"
  }
  
}

resource "aws_route" "public_internet_access" {
    route_table_id = aws_route_table.public_rt.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_assoc" {
    count          = length(aws_subnet.public_subnet)
    subnet_id = aws_subnet.public_subnet[count.index].id
    route_table_id = aws_route_table.public_rt.id


}