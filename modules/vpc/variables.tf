variable "name_prefix" { type = string }

variable "vpc_cidr" { type = string }

variable "az" {
  type        = string
  description = "Availability Zone"
}

variable "public_subnet_cidr" { type = string }
variable "private_subnet_cidr" { type = string }