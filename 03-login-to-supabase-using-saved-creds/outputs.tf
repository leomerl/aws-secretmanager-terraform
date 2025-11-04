output "connection_string" {
  description = "PostgreSQL connection string (sensitive)"
  value       = "postgresql://${local.db_credentials.username}:${local.db_credentials.database_password}@${local.db_credentials.host}:${local.db_credentials.port}/${local.db_credentials.database}"
  sensitive   = true
}

output "host" {
  description = "Database host"
  value       = local.db_credentials.host
  sensitive   = true
}

output "port" {
  description = "Database port"
  value       = local.db_credentials.port
  sensitive   = true
}

output "database" {
  description = "Database name"
  value       = local.db_credentials.database
  sensitive   = true
}

output "username" {
  description = "Database username"
  value       = local.db_credentials.username
  sensitive   = true
}

output "credentials_retrieved" {
  description = "Confirmation that credentials were successfully retrieved"
  value       = "Successfully retrieved PostgreSQL credentials from AWS Secrets Manager"
}
