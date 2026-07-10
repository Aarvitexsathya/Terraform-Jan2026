provider "aws" {
  region = "us-east-1"
  alias  = "virginia"

}

provider "aws" {
  region = "us-east-2"
  alias  = "ohio"

}

resource "aws_instance" "samplealias" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"
  tags = {
    Name = "SampleInstanceAlias"
  }
  provider = aws.virginia

}

resource "aws_instance" "sampleohio" {
    ami           = "ami-05f30bc03d7e942e5"
    instance_type = "t4g.micro"
    tags = {
        Name = "SampleInstanceAliasOhio"
    }
    provider = aws.ohio 
}