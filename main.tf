terraform {
  backend "s3" {
    bucket         = "lab7aterraformstate"
    key            = "terraform/state.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "lab7aterraformlock"
    dynamodb_table_key = "lockid"  
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-Test-Instance"
  }
}
