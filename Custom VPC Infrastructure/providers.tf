provider "aws" {
    region = "ap-south-1"

    default_tags {
      tags = {
        project = var.proj
        environment = var.env
        managedBy = "Terraform"
      }
    }
}

data "aws_availability_zones" "availability" {
  state = "available"
}