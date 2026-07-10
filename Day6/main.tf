module "sample" {
    source = "./modules/sample"
    ami_id = var.ami_id
    instance_type = var.instance_type
  
}