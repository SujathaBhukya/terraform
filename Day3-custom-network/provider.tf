## creation of VPC
resource "aws_vpc" "dev" {
  cidr_block = "10.0.0.0/16"
  tags = {
    name = "dev-vpc"
  }
}
## creation of subnet 1
resource "aws_subnet" "dev-1" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.dev.id
    availability_zone = "us-east-1a"
    tags = {
        name = "dev-subnet-1"
    }
}

## creation of subnet2
resource "aws_subnet" "dev-2" {
    cidr_block = "10.0.0.0/24"
    vpc_id = aws_vpc.dev.id
    availability_zone = "us-east-1b"
    tags = {
        name = "dev-subnet-2"
    }
}
## creation of IGW

resource "aws_internet_gateway" "dev" {
  vpc_id = aws_vpc.dev.id
  tags = {
    name = "igw-sb"
  }
}

##creation of RT

resource "aws_route_table" "dev" {
    vpc_id = aws_vpc.dev.id
    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.dev.id
    }
    tags = {
      name = "rt-sb"
    }
  
}

##creation of route table association 

resource "aws_route_table_association" "dev" {
    route_table_id = aws_route_table.dev.id
    subnet_id = aws_subnet.dev-1.id
  
}

# ##Creation of elasticIP
resource "aws_eip" "dev" {
    domain = "vpc"
    tags = {
      name = "nat-eip"
    }
  
}
##creation of nat gatway

resource "aws_nat_gateway" "dev" {
    allocation_id = aws_eip.dev.id
    subnet_id = aws_subnet.dev-1.id
    tags = {
      name ="nat-gw_sb"
    }
  
}

##creation of private RT

resource "aws_route_table" "dev_nat_rt" {
    vpc_id = aws_vpc.dev.id
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.dev.id
    }
    tags = {
      name = "private_RT"
    }
  
}

##creation of Natway association 

resource "aws_route_table_association" "dev-nat-rt-asso" {
    subnet_id = aws_subnet.dev-2.id
    route_table_id = aws_route_table.dev_nat_rt.id
  
}

resource "aws_security_group" "sg" {
    name = "sg_sb"
    description = "Allow SSH and HTTP"
    vpc_id = aws_vpc.dev.id

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1" ##any protocol
        cidr_blocks = ["0.0.0.0/0"]
    } 
  
}

##creation of server

resource "aws_instance" "dev-pub-ec2" {
    ami = "ami-077b05da33b42e8ba"
    instance_type = "t2.micro"
    subnet_id = aws_subnet.dev-1.id
    vpc_security_group_ids = [aws_security_group.sg.id]


  
}

