provider "aws" {
  region = var.aws-region

  default_tags {
        tags = {
          project = var.proj-name
          env = var.env-name
          managedBy = "Terraform"
        }
  }
}

data "availability_zones" "available" {
  state = "available"
}