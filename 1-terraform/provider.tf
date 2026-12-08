provider "aws" {
  region = "us-west-2"
}

# terraform {
#   backend "s3" {
#     bucket = "my-terraform-statefile-bucket0123456"
#     key    = "terraform.tfstate01"
#     region = "us-west-2"
#   }
# }