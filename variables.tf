variable "project_id" {
  description = "GCP Project ID"
  default     = "gcpharun"
  type        = string
}

variable "region" {
  description = "GCP Project Region"
  default     = "us-central1"
  type        = string
}

variable "bucket_name" {
  description = "Enter your bucket_name"
  type        = string
}

variable "source_bucket_name" {
  description = "Enter your source bucket_name"
  type        = string
}
