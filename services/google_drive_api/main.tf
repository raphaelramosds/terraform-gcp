# The OAuth client and consent screen must be created in the console (no Terraform support)
resource "google_project_service" "drive" {
  project            = var.project_id
  service            = "drive.googleapis.com"
  disable_on_destroy = false
}
