resource "aws_vpc" "project" {
    cidr_block = "10.0.0.0/16"
    enable_dns_hostnames = true
    enable_dns_support = true
    tags = {
      Name = "cust_vpc"
    }
  
}

#public subnets

resource "aws_subnet" "pub-1" {
    vpc_id = aws_vpc.project.id
    cidr_block = var.public_subnet_1_cidr
    availability_zone = var.availability_zone_1a
    map_public_ip_on_launch = true
    tags = {
      Name = "public-1"

    }

  
}

resource "aws_subnet" "pub-2" {
  vpc_id = aws_vpc.project.id
  cidr_block = "10.0.1.0/24"
  availability_zone = us-east-1b
  map_public_ip_on_launch = true
  tags = {
    Name = "public-2"
  }
}

#private web subnets

resource "aws_subnet" "pvt-1" {
  vpc_id = aws_vpc.project.id
  cidr_block = "10.0.2.0/24"
  availability_zone = us-east-1a
  tags = {
    Name = "private-1"
  }
}

resource "aws_subnet" "pvt-2" {
  vpc_id = aws_vpc.project.id
  cidr_block = "10.0.3.0/24"
  availability_zone = us-east-1b
  tags = {
    Name = "private-2"
  }
}

#private application subnets

resource "aws_subnet" "pvt-app-1" {
  vpc_id = aws_vpc.project.id
  cidr_block = "10.0.4.0/24"
  availability_zone = us-east-1a
  tags = {
    Name = "private-app-1"
  }
}

resource "aws_subnet" "pvt-app-2" {
  vpc_id = aws_vpc.project.id
  cidr_block = "10.0.5.0/24"
  availability_zone = us-east-1b
  tags = {
    Name = "private-app-2"
  }
}

#private db subnets

resource "aws_subnet" "pvt-db-1" {
  vpc_id = aws_vpc.project.id
  cidr_block = "10.0.6.0/24"
  availability_zone = us-east-1a
  tags = {
    Name = "private-db-1"
  }
}

resource "aws_subnet" "pvt-db-2" {
  vpc_id = aws_vpc.project.id
  cidr_block = "10.0.7.0/24"
  availability_zone = us-east-1b
  tags = {
    Name = "private-db-2"
  }
}

#internet gateway resource

resource "aws_internet_gateway" "vpc-ig" {
    vpc_id = aws_vpc.project.id
    tags = "cust-ig"
  
}

#route table resources

resource "aws_route_table" "pub-rt" {
    vpc_id = aws_vpc.project.id
    tags = {
      Name = "public-rt"

    }
    route = {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.vpc-ig.id


    }
    
  
}

resource "aws_route_table_association" "public" {
    for_each = {
      pub-1 = aws_subnet.pub-1.id
      pub-2 = aws_subnet.pub-2.id

    }
    subnet_id = each.value
    route_table_id = aws_route_table.pub-rt.id

  
}


#nat gateway resource

resource "aws_eip" "name" {
  
}

resource "aws_nat_gateway" "name" {
  subnet_id = aws_subnet.pub-1.id
  allocation_id = aws_eip.name.id
  connectivity_type = "public"
  tags = {
    Name = "nat-pvt"
  }
}

#private route table resource

resource "aws_route_table" "pvt-rt" {
    vpc_id = aws_vpc.project.id
    tags = {
      Name = "private-rt"
    }

    route = {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.name.id
    }
  
}

resource "aws_route_table_association" "private" {
    for_each = {
        web-1 = aws_subnet.pvt-1.id
        web-2 = aws_subnet.pvt-2.id
        app-1 = aws_subnet.pvt-app-1.id
        app-2 = aws_subnet.pvt-app-2.id
    }
     subnet_id = each.value
     route_table_id = aws_route_table.pvt-rt.id

  
}