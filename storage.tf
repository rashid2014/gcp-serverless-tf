resource "google_storage_bucket" "trigger_bucket" {
  name     = var.bucket_name
  location = var.region
}
