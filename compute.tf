resource "google_compute_instance" "project-1-vm-2" {
  name         = "fern"
  machine_type = "e2-micro"
  zone         = "us-central1-b"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
      type  = "pd-standard"
      labels = { env = "env",
        git_project = "terra-gcp-configs"
        startup_script = ""
      }
    }
  }



  network_interface {
    network = google_compute_network.project_internal.self_link

    subnetwork = google_compute_subnetwork.project_internal_subnet.self_link
  }



  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

}
