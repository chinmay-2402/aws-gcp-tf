resource "google_vpc_access_connector" "this" {
  name          = "${var.service_name}-connector"
  project       = var.project_id
  region        = var.region
  network       = var.vpc_network
  ip_cidr_range = "10.8.0.0/28"
}
resource "google_cloud_run_v2_service" "this" {
  name     = var.service_name
  location = var.region
  project  = var.project_id

  template {
    containers {
      image = var.image

      resources {
        limits = {
          cpu    = var.cpu
          memory = var.memory
        }
      }

      dynamic "env" {
        for_each = var.env_vars
        content {
          name  = env.key
          value = env.value
        }
      }
    }

    vpc_access {
      connector = google_vpc_access_connector.this.id
      egress    = "ALL_TRAFFIC"
    }
  }

  ingress = "INGRESS_TRAFFIC_INTERNAL_ONLY"
}

resource "google_cloud_run_service_iam_member" "internal" {
  project  = var.project_id
  location = var.region
  service  = google_cloud_run_v2_service.this.name
  role     = "roles/run.invoker"
  member   = "allAuthenticatedUsers"
}
