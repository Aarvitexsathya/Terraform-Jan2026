resource "aws_instance" "sample" {
    ami = var.ami_id
    instance_type = var.instance_type
    tags = {
        Name = "SampleInstance"
    }
  
}