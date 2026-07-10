provider "aws" {
    region = "us-east-1"
  
}

resource "aws_instance" "backendserver" {
    ami = "ami-0c02fb55956c7d316"
    instance_type = "t3.micro"
    tags = {
        Name = "BackendServer"
    }
  
}

resource "aws_s3_bucket" "backendaarvitex" {
    bucket = "backendaarvitex"
  
}

resource "aws_s3_bucket_versioning" "versioning" {
    bucket = aws_s3_bucket.backendaarvitex.id
    versioning_configuration {
        status = "Enabled"
    }
  
}

resource "aws_dynamodb_table" "terraformlock" {
    name         = "terraform-lock"
    billing_mode = "PAY_PER_REQUEST"
    hash_key     = "LockID"

    attribute {
        name = "LockID"
        type = "S"
    }
  
}