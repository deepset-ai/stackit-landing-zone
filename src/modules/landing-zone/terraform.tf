terraform {
  required_version = ">= 1.5"

  required_providers {
    stackit = {
      source  = "stackitcloud/stackit"
      version = "0.107.1"
    }
    time = {
      source  = "hashicorp/time"
      version = "~> 0.14.0"
    }
  }
}