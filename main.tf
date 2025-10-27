terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "lab1" {
  source = "./modules/lab1"
  count  = var.enable_lab1 ? 1 : 0

  public_key = var.lab_public_key
}
