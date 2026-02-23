variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "az" {
  type        = string
  description = "Availability Zone (e.g. us-east-1a)"
  default     = "us-east-1a"
}

variable "name_prefix" {
  type    = string
  default = "lab-bastion"
}

variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.10.1.0/24"
}

variable "private_subnet_cidr" {
  type    = string
  default = "10.10.2.0/24"
}

variable "my_ip_cidr" {
  type        = string
  description = "Seu IP público em CIDR, ex: 203.0.113.10/32"
}

variable "key_name" {
  type        = string
  description = "Nome do Key Pair existente na AWS (EC2 Key Pairs)"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}