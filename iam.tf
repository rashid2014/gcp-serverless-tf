resource "google_service_account" "function_sa" {
  account_id   = "gcs-function-sa"
  display_name = "GCS Cloud Function Service Account"
}

resource "google_project_iam_member" "function_logging" {
  project = google_service_account.function_sa.project
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.function_sa.email}"
}