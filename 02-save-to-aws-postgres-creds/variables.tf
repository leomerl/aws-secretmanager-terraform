variable "supabase_access_token" {
  description = "Supabase access token"
  type        = string
  sensitive   = true
}

variable "supabase_organization_id" {
  description = "Supabase organization ID"
  type        = string
}

variable "project_name" {
  description = "Name of the Supabase project"
  type        = string
  default     = "production-db"
}

variable "database_password" {
  description = "Database password for the Supabase project"
  type        = string
  sensitive   = true
}

variable "supabase_region" {
  description = "Supabase region"
  type        = string
  default     = "eu-central-1"
}

variable "secret_name" {
  description = "Name for the AWS Secrets Manager secret"
  type        = string
  default     = "supabase-postgres-credentials"
}
