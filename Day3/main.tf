#This is resource block1

resource "aws_instance" "samplevar" {
  ami           = var.ami_id
  instance_type = var.type_instance

  tags = {
    Name = "SampleInstanceVar"
  }

}

# #This is vpc resource block

resource "aws_vpc" "aarvivpc" {

  cidr_block           = var.cidr_block
  enable_dns_hostnames = true

  tags = {
    Name        = var.Name
    environment = var.environment
    partner     = "AarviTex"
    businessowner = "sathya" 
    team        = "Cloud"
  }
}