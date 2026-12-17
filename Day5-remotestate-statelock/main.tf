resource "aws_vpc" "dev" {
    cidr_block = "10.0.0.0/16"
    tags ={
        name = "vpc-sb"
    }
  
}

resource "aws_subnet" "name" {
    vpc_id = aws_vpc.dev.id
    cidr_block = "10.0.0.0/25"
  
}