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