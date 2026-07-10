#This is resource block1

resource "aws_instance" "samplevar" {
  ami           = var.ami_id
  instance_type = var.type_instance

  tags = {
    Name = "SampleInstanceVar"
  }

}

#This is resource block2

resource "aws_instance" "samplevar2" {
  ami           = var.ami_id
  instance_type = var.type_instance

  tags = {
    Name = "SampleInstanceVar"
  }

}
