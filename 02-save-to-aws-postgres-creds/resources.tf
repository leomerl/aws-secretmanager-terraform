resource "supabase_project" "production" {
  organization_id   = var.supabase_organization_id
  name              = var.project_name
  database_password = var.database_password
  region            = var.supabase_region
}

data "supabase_pooler" "production" {
  project_ref = supabase_project.production.id
}

resource "aws_secretsmanager_secret" "postgres_credentials" {
  name        = var.secret_name
  description = "Supabase PostgreSQL database credentials"
}

resource "aws_secretsmanager_secret_version" "postgres_credentials" {
  secret_id = aws_secretsmanager_secret.postgres_credentials.id
  secret_string = jsonencode({
    project_id        = supabase_project.production.id
    database_password = var.database_password
    pooler_urls       = data.supabase_pooler.production.url
    host     = "db.${supabase_project.production.id}.supabase.co"
    port     = 5432
    database = "postgres"
    username = "postgres"
    password = var.database_password
  })
}
