resource "google_storage_bucket" "source_bucket" {
  name     = "${var.project_id}-${var.source_bucket_name}"
  location = var.region
}

resource "google_storage_bucket_object" "source_zip" {
  name   = "function-source.zip"
  bucket = google_storage_bucket.source_bucket.name
  source = "function-source.zip"
}