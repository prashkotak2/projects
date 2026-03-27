##### network variables.tf #####
variable "vpc_cidr" {}

variable "public_cidrs" {}

variable "private_cidrs" {}

variable "NAT" {}

data "aws_availability_zones" "available" {}