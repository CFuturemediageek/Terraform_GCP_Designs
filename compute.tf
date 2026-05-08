resource "google_compute_instance" "ProjectVM_2" {
  name         = "Fern"
  machine_type = "e2-micro"
  zone         = "us-central1-b"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
      type  = "pd-standard"
      labels = { env = "env",
        vm_owner    = "Fern",
        git_project = "Terra_GCP_Configs"
      }
    }
  }




  network_interface {
    network = "google_compute_network.lab.vpc.id"

    subnetwork = "google_compute_subnetwork.lab.vpc.id"
  }



  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

}
