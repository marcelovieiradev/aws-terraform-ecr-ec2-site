terraform {
  backend "s3" {
    bucket  = "meu-bucket-marcelov"
    key     = "marcelo-site/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }

  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.40"
    }
  }
}