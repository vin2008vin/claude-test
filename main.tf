provider "aws" {
    region = "ap-south-1"
    access_key = "hardcoded_access_key"
    secret_key = "hardcoded_secret_key"
}



terraform {
  backend "s3" {
    bucket       = "mycompany-tfstate-ap-south-1"
    key          = "dev/ec2/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
   # use_lockfile = true   # native S3 locking, Terraform >= 1.10
  }
}

resource "aws_instance" "tfstateexample" {
    ami = "ami-03db9d0d2480429f1"
    instance_type = "t2.micro"
    tags = {
        name = "tfstateexample"
    }
}

