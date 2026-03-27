##### main.variables.tf
variable "region" {
  default = "us-east-1"
}

variable "profile" {
  default = "test"
}
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_cidrs" {
  default = [ "10.0.1.0/24",
              "10.0.2.0/24",
              "10.0.3.0/24",
              "10.0.4.0/24",
              "10.0.5.0/24",
              "10.0.6.0/24"
            ]
         }

variable "private_cidrs" {
  default = [ "10.0.11.0/24",
              "10.0.12.0/24",
              "10.0.13.0/24",
              "10.0.14.0/24",
              "10.0.15.0/24",
              "10.0.16.0/24"
            ]
        }

variable "NAT" {
  default = "10.0.21.0/24"
}
data "aws_availability_zones" "available" {}

