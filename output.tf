output "strapi_config_path" {
  value       = local_file.strapi_config.filename
  description = "Path to the simulated Strapi config file"
}

output "strapi_db_path" {
  value       = local_file.strapi_db.filename
  description = "Path to the simulated Strapi database file"
}

output "strapi_uploads_path" {
  value       = local_file.strapi_uploads.filename
  description = "Path to the simulated Strapi uploads folder"
}
output "strapi_api_path" {
  value       = local_file.strapi_api_folder.filename
  description = "Path to the simulated Strapi API folder"
}

