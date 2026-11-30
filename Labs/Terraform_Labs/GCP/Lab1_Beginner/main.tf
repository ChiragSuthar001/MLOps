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
    project = var.project_id # Replace with your project ID
    region  = var.region
    zone    = var.zone
}

locals {
  artifact_repo_image_prefix = "${var.region}-docker.pkg.dev/${var.project_id}/${var.artifact_registry_repo}"
}

# Enable the required APIs
resource "google_project_service" "vertex_ai" {
  service            = "aiplatform.googleapis.com"
  disable_on_destroy = true
}

resource "google_project_service" "artifact_registry" {
  service            = "artifactregistry.googleapis.com"
  disable_on_destroy = true
}

resource "google_project_service" "storage" {
  service                    = "storage.googleapis.com"
  disable_on_destroy         = true
  disable_dependent_services = true
}

resource "google_artifact_registry_repository" "my_artifact_registry" {
    count = var.create_artifact_registry_repo ? 1 : 0
    location = var.region
    repository_id = var.artifact_registry_repo
    format = "DOCKER"
    description = "Terraform Artifact Registry for Docker images"
    
    depends_on = [ google_project_service.artifact_registry ]
}


resource "google_storage_bucket" "terraform-lab-bucket" {
    name          = "terraform-lab-bucket-unique"
    location      = var.region
    force_destroy = true

    versioning {
        enabled = true
    }

    lifecycle_rule {
        action {
            type = "Delete"
        }
        condition {
            age = 30
        }
    }

    depends_on = [ google_project_service.storage ]
}