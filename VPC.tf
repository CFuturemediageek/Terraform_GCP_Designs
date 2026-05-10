# VPC NETWORK
# -------------------------------
resource "google_compute_network" "project_internal" {
  name                    = "project-1vpc"
  auto_create_subnetworks = false

}



# -------------------------------
# SUBNET
resource "google_compute_subnetwork" "project_internal_subnet" {
  name                  = "proj-us-central1-internal"
  ip_cidr_range         = "10.8.1.0/29"
  region                = "us-central1"
  network               = google_compute_network.project_internal.self_link
  private_ip_google_access = true

  log_config {
    aggregation_interval = "INTERVAL_30_SEC"
    flow_sampling        = 0.05
    metadata             = "CUSTOM_METADATA"
  }
}


resource "google_compute_instance_group" "unmanaged-group" {
  name        = "unmanaged-internal-test"
  description = "Terraform test instance group for internal web vm"
  zone        = "us-central1-b"
}