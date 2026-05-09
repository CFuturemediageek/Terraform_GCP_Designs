terraform {
  required_version = ">= 1.3.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project     = "Step-Cloud-438711"
  region      = "us-central1"
  zone        = "us-central1-b"
}