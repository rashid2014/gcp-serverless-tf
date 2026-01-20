resource "google_project_service" "apis" {
  for_each = toset(
    [
      "cloudfunctions.googleapis.com",
      "run.googleapis.com",
      "eventarc.googleapis.com",
      "storage.googleapis.com"
    ]
  )
  service = each.key
}