resource "google_cloudfunctions2_function" "gcs_function" {
  name     = "gcs-file-upload"
  location = var.region

  build_config {
    runtime     = "python311"
    entry_point = "gcs_file_upload"
    #environment_variables = {
    #  GOOGLE_FUNCTION_SOURCE = "main.py"
    #}

    source {
      storage_source {
        bucket = google_storage_bucket.source_bucket.name
        object = google_storage_bucket_object.source_zip.name
      }
    }
  }

  service_config {
    service_account_email = google_service_account.function_sa.email
    available_memory      = "256Mi"
    timeout_seconds       = 60
  }


  event_trigger {
    trigger_region = var.region
    event_type     = "google.cloud.storage.object.v1.finalized"

    event_filters {
      attribute = "bucket"
      value     = google_storage_bucket.trigger_bucket.name
    }
  }

  depends_on = [google_project_service.apis]
}