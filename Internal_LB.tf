resource "google_compute_forwarding_rule" "internal-lb" {
  name                  = "internal-lb1"
  load_balancing_scheme = "INTERNAL"
  backend_service       = google_compute_region_backend_service.ilb_backend.self_link
network    = google_compute_network.project_internal.self_link
subnetwork = google_compute_subnetwork.project_internal_subnet.self_link
  ip_protocol           = "TCP"
  ports                 = ["443"]
  region                = "us-central1"
}


resource "google_compute_region_backend_service" "ilb_backend" {
  name                  = "ilb-backend-service"
  region                = "us-central1"
  load_balancing_scheme = "INTERNAL"
  protocol              = "TCP"
}