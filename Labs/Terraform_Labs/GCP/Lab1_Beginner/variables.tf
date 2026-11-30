variable "project_id" {
  type        = string
  description = "The Google Cloud project id to deploy resources into."
  default     = "striped-bastion-441813-m9"
}

variable "region" {
  type        = string
  description = "The Google Cloud region to deploy resources into."
  default     = "us-central1"
}

variable "zone" {
  type        = string
  description = "The Google Cloud zone to deploy resources into."
  default     = "us-central1-a"
}

variable "bucket_name" {
  type        = string
  description = "The name of the GCS bucket to create."
  default     = "test-bucket-terraform-lab"
}

variable "artifact_registry_repo" {
  type        = string
  description = "Artifact Registry repository used for storing Docker images."
  default     = "terraform-lab-docker-reg"
}

variable "create_bucket" {
  type        = bool
  description = "Creates a GCS bucket if set to true. Assumes the bucket already exists if false."
  default     = true
}

variable "create_artifact_registry_repo" {
  type        = bool
  description = "Creates an Artifact Registry repository if set to true. Assumes the repository already exists if false."
  default     = true
}
