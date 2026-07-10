provider "aws" {
  region = "us-east-1"

}

# This is input variable block
variable "ami_id" {
  description = "This is variable for ami id"
  type        = string
  default     = "ami-0c02fb55956c7d316"

}

variable "type_instance" {
  description = "this is instance type"
  type        = string
  default     = "t3.micro"

}

#This is resource block

resource "aws_instance" "samplevar" {
  ami           = var.ami_id
  instance_type = var.type_instance

  tags = {
    Name = "SampleInstanceVar"
  }

}

#Output varaible block

output "publicip1" {
    value = aws_instance.samplevar.public_ip
    description = "This is public ip of the instance"
  
}
