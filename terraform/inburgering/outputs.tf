output "backend_service_id" {
  description = "Railway backend service ID"
  value       = railway_service.backend.id
}

output "project_id" {
  description = "Railway project ID"
  value       = local.project_id
}

output "staging_environment_id" {
  description = "Railway staging environment ID"
  value       = railway_environment.staging.id
}

output "production_environment_id" {
  description = "Railway production environment ID"
  value       = railway_environment.production.id
}
