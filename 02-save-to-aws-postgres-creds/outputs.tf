output "secret_arn" {
  description = "ARN of the PostgreSQL credentials secret"
  value       = aws_secretsmanager_secret.postgres_credentials.arn
}

output "secret_id" {
  description = "ID of the PostgreSQL credentials secret"
  value       = aws_secretsmanager_secret.postgres_credentials.id
}

output "secret_name" {
  description = "Name of the PostgreSQL credentials secret"
  value       = aws_secretsmanager_secret.postgres_credentials.name
}
