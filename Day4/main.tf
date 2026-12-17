resource "aws_vpc" "my_vpc" {
    cidr_block = var.vpc_cidr
    tags = {
        Name "my_vpc"

    }
}
   
   resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.my_vpc.id 
    cidr_block = var.public_cidr
    map_public_ip_on_launch = true 
    availability_zone = var.public_az
    tags = {
      Name = "public_subnet"
    }
}

resource "aws_subnet"  "private_subnet" {
    vpc_id = aws_vpc.my_vpc.vpc_id
    cidr_block = var.private_cidr
    availability_zone = var.private_az
    tags = {
        Name = "private_subnet"

    }
}

resource "aws_internet_gateway" "IGW" {
    vpc_id = aws_vpc.my_vpc.id
    tags = {
        Name = "IGW"

    }

}

resource "aws_eip" "nat_eip" {
    domain = "vpc"
    tags = {
        Name = "nat_eip"
    }
}

resource "aws_nat_gateway" "nat_gateway" {
    subnet_id = aws_subnet.private_subnet.id
    allocation_id = aws_eip.nat_eip.id
    tags = {
        Name = "nat_gateway"

    }
}

resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.my_vpc.id
    route {
        gateway_id = aws_internet_gateway.IGW.id
        cidr_block = "0.0.0.0/0"
        
}