resource "google_compute_forwarding_rule" "ilb" {
  name                  = "internal-lb1"
  load_balancing_scheme = "INTERNAL"
  backend_service       = google_compute_region_backend_service.ilb_backend.id
  network               = "project-1-vpc"
  subnetwork            = "internal-ilb-subnet"
  ip_protocol           = "TCP"
  ports                 = ["443"]
  region                = "us-east1"
}


resource "google_compute_region_backend_service" "ilb_backend" {
  name                  = "ilb-backend-service"
  health_checks         = [google_compute_health_check.ilb_check.id]
  region                = "us-east1"
  protocol              = "TCP"
}