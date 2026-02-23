variable "name_prefix" { type = string }

variable "vpc_id" { type = string }
variable "public_subnet_id" { type = string }
variable "private_subnet_id" { type = string }

variable "my_ip_cidr" {
  type        = string
  description = "Seu IP público /32"
}

variable "key_name" { type = string }

variable "instance_type" {
  type    = string
  default = "t3.micro"
}