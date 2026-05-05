provider "aws" {
  region = "ap-southeast-1"
}

terraform {
  backend "s3" {
    bucket = "sctp-ce12-tfstate-bucket"
    key    = "zc-bucket-1234567890.tfstate"
    region = "ap-southeast-1"
  }
}

resource "aws_s3_bucket" "name" {
  bucket = "zc-bucket-1234567890"
}