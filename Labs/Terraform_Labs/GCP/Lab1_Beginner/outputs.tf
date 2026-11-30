output "artifact_registry_repo" {
  value       = var.artifact_registry_repo
  description = "Artifact Registry repository id."
}

output "artifact_registry_image_prefix" {
  value       = local.artifact_repo_image_prefix
  description = "Artifact Registry image for docker images."
}

output "bucket_name" {
  value       = local.bucket_name
  description = "GCS bucket name for artifacts."
}
