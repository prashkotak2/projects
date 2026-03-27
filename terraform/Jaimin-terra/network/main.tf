##### network main.tf #####
#provider "aws" {
#  region = "us-east-1"
#  profile = "test"
#}
######## VPC Creation #################

resource "aws_vpc" "custom_vpc" {
  cidr_block =  "${var.vpc_cidr}"
  enable_dns_hostnames = true
  enable_dns_support = true
  tags = {
    Name = "custom_vpc"
  }
}

############### NAT GATEWAY #############

resource "aws_subnet" "NAT" {
  cidr_block = "${var.NAT}"
  vpc_id = "${aws_vpc.custom_vpc.id}"
  tags = {
       Name = "NAT"
  }
}
resource "aws_route_table_association" "NAT_association" {
  subnet_id = "${aws_subnet.NAT.id}"
  route_table_id = "${aws_route_table.NAT.id}"

}

resource "aws_route_table" "NAT" {
  vpc_id = "${aws_vpc.custom_vpc.id}"
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id ="${aws_internet_gateway.custom_igw.id}"
  }
  tags = {
    Name = "NAT"
  }
}
################ Public Subnet ##################

resource "aws_subnet" "public_subnet" {
  count = "${length(data.aws_availability_zones.available.names)}"
  vpc_id = "${aws_vpc.custom_vpc.id}"
  cidr_block = "${element(var.public_cidrs,count.index)}"
  map_public_ip_on_launch = true
  availability_zone = "${data.aws_availability_zones.available.names[count.index]}"
  tags = {
    Name = "public_${count.index+1}"
  }
}

resource "aws_route_table_association" "custom_public_association" {
  #count = "${aws_subnet.public_subnet.count}"
  count = length(aws_subnet.public_subnet)
  #subnet_id = "${aws_subnet.public_subnet.*.id[count.index]}"
  subnet_id = "${aws_subnet.public_subnet.*.id[count.index]}"
  route_table_id = "${aws_route_table.custom_public.id}"

}

resource "aws_route_table" "custom_public" {
  vpc_id = "${aws_vpc.custom_vpc.id}"
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id ="${aws_internet_gateway.custom_igw.id}"
  }
  tags = {
    Name = "public"
  }
}

resource "aws_internet_gateway" "custom_igw" {
  vpc_id = "${aws_vpc.custom_vpc.id}"
  tags = {
    Name = "igw"
  }
}


############ private subnet ################

resource "aws_subnet" "private_subnet" {
  count = "${length(data.aws_availability_zones.available.names)}"
  vpc_id = "${aws_vpc.custom_vpc.id}"
  cidr_block = "${element(var.private_cidrs,count.index)}"
  map_public_ip_on_launch = true
  availability_zone = "${data.aws_availability_zones.available.names[count.index]}"

  tags = {
    Name = "private_${count.index+1}"
  }
}

resource "aws_route_table_association" "custom_private_association" {
  #count = "${aws_subnet.private_subnet.count}"
  count = length(aws_subnet.private_subnet)
  route_table_id = "${aws_route_table.custom_private.id}"
  subnet_id = "${aws_subnet.private_subnet.*.id[count.index]}"
}

resource "aws_nat_gateway" "ng" {
  allocation_id = "${aws_eip.ng_eip.id}"
  depends_on = ["aws_internet_gateway.custom_igw"]
  subnet_id = "${aws_subnet.NAT.id}"
}

resource "aws_eip" "ng_eip" {
  vpc = true
}

resource "aws_route_table" "custom_private" {
  vpc_id = "${aws_vpc.custom_vpc.id}"
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = "${aws_nat_gateway.ng.id}"
  }
  tags = {
    Name = "private"
  }
}