variable "cidr" {
    description = "This block for CIDR"
    default = "10.0.0.0/24"
    type = string
  
}

variable "name" {
    description = "The name of VPC"
    default = "my_vpc_sb"
    type = string
  
}