terraform {
  backend "s3" {
    bucket = "mybucket-sb1"
    key = "terraform.tfstate"
    region = "us-east-1"
    
  }
}