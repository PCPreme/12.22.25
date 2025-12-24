terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.18.0"
    }
  }
}

# terraform {
#   backend "s3" {
#     bucket = "yacht-party-con-chicas-lindas"
#     key    = "necesito/goya/por/todo-comida/terraform.tfstate"
#     region = "us-east-1"
#   }
# }


provider "aws" {
  # Configuration options

  region = "us-east-1"

  default_tags {
    tags = {
      ManagedBy = "Terraform"
    }
  }
}