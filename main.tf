terraform {
  required_version = ">= 1.3.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"


      backend = "gcs" }
        bucket = "pi_project_terrastate"
        prefix = "dev/Work_Terraflow"
      }
    }
  

provider "google" {
  project = "Step-Cloud-438711"
  region  = "us-central1"
  zone    = "us-central1-b"
  credentials = file("step-cloud-438711-f53da0c7b2eb.json")
}
