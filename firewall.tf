resource "google_compute_firewall" "internal_rules" {
  name = "internal_fw"
  network = "project-1-vpc"

  allow {
      protocol = "tcp"
  ports = ["443", "80"]
  }
  
  source_ranges = ["10.0.0.0/16",
           "130.211.0.0/22",
           "35.191.0.0/16"
  ] 
  target_tags = ["internal_firewall"]
}
