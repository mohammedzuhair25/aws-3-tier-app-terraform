terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }

    mysql = {
      source  = "petoju/mysql"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.region
}