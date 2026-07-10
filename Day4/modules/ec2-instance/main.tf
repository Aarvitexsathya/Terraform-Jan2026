resource "aws_instance" "moduleserver" {
    ami = var.ami_id
    instance_type = var.type_instance
    tags = {
        Name = "ModuleInstance"
    }
  
}