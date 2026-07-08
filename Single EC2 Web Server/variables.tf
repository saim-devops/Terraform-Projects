variable "aws-region" {
  default = "ap-south-1"
  type = string
}

variable "proj-name" {
  default = "proj1"
  type = string
}

variable "env-name" {
  default = "dev-env"
  type = string
}

variable "cidr-block" {
  default = "10.0.0.0/16"
  type = string
}

variable "public_subnet_cidrs" {
  default = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.3.0/24"
  ]
  type = list(string)
}

variable "private_subnet_cidrs" {
  default = [
    "10.0.11.0/24",
    "10.0.12.0/24",
    "10.0.13.0/24"
  ]
  type = list(string)
}

variable "ssh-key" {
    description = "This is ssh key for this but we call it from terraform.tfvars"
    type = string
  
}

variable "inst-type" {
    default = "t3.micro"
    type = string
  
}