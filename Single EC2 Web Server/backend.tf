terraform {
    required_version = ">= 1.6.0"
  required_providers {
    aws = {
        version = "~> 6.0"
        source = "hashicorp/aws"
    }
    random = {
        version = "~> 3.6"
        source = "hashicorp/random"
    }
  }
}