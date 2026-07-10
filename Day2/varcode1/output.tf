#Output varaible block

output "publicip1" {
  value       = aws_instance.samplevar.public_ip
  description = "This is public ip of the instance"

}