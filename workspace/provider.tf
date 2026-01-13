terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.26.0"
    }
  }

  backend "s3" {
    bucket = "remote-statefile-dummy" # now terraform says dont save state in local save itin this s3 bucket
    key    = "workspace-demo" # key is with this filename state should be stored
    region = "us-east-1"
    encrypt = true # if somebody  try to access the aws state then it would be encrypted
    use_lockfile = true #native locking
  
  }
}

provider "aws" {
  # Configuration options
}