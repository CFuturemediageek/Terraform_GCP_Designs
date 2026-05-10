resource "google_compute_firewall" "internal_rules" {
  name    = "internal-fw"

  network = google_compute_network.project_internal.self_link

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = [
    "10.0.0.0/16",
    "130.211.0.0/22",
    "35.191.0.0/16"
  ]

  target_tags = ["internal-firewall"]
}