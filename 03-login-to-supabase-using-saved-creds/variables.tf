variable "secret_name" {
  description = "Name of the AWS Secrets Manager secret containing PostgreSQL credentials"
  type        = string
  default     = "supabase-postgres-credentials"
}
