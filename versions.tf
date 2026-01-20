terraform {
  required_version = ">= 1.6.0"

  cloud {
    organization = "puddle-devops"

    workspaces {
      name = "nti-task"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.30"
    }
  }
}
