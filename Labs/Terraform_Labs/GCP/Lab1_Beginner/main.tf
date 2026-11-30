terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 6.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

locals {
  artifact_repo_image_prefix = "${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo}"

  # Bucket names are global across all of GCS, so default to one derived from the project id.
  bucket_name = var.bucket_name != "" ? var.bucket_name : "${var.project_id}-terraform-lab"
}

# Enable the required APIs.
# disable_on_destroy = false so `terraform destroy` doesn't switch off APIs
# that other resources in the project may rely on.
resource "google_project_service" "vertex_ai" {
  service            = "aiplatform.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "artifact_registry" {
  service            = "artifactregistry.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "storage" {
  service            = "storage.googleapis.com"
  disable_on_destroy = false
}

resource "google_artifact_registry_repository" "my_artifact_registry" {
  count         = var.create_artifact_registry_repo ? 1 : 0
  location      = var.region
  repository_id = var.artifact_registry_repo
  format        = "DOCKER"
  description   = "Terraform Artifact Registry for Docker images"

  depends_on = [google_project_service.artifact_registry]
}

resource "google_storage_bucket" "terraform-lab-bucket" {
  count         = var.create_bucket ? 1 : 0
  name          = local.bucket_name
  location      = var.region
  force_destroy = true

  versioning {
    enabled = true
  }

  # Delete old (noncurrent) object versions 30 days after they were replaced.
  # Live objects are kept.
  lifecycle_rule {
    action {
      type = "Delete"
    }
    condition {
      days_since_noncurrent_time = 30
    }
  }

  depends_on = [google_project_service.storage]
}
