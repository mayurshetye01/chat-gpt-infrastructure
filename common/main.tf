terraform {

  backend "s3" {
    bucket = "chat-gpt-terraform-state"
    key    = "terraform/envs/common"
    region = "eu-central-1"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "4.52.0"
    }
  }
  required_version = ">= 1.1.0"
}

provider "aws" {
  region = "eu-central-1"
}