variable "proj" {
  default = "cust-vpc-infra"
  type = string
}

variable "env" {
  default = "dev"
  type = string
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
  type = string
}

variable "public_cidr" {
  default = [ "10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24" ]
  type = list(string)
}

variable "private_cidr" {
  default = [ "10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24" ]
  type = list(string)
}