data "aws_secretsmanager_secret" "postgres_credentials" {
  name = var.secret_name
}

data "aws_secretsmanager_secret_version" "postgres_credentials" {
  secret_id = data.aws_secretsmanager_secret.postgres_credentials.id
}

locals {
  db_credentials = jsondecode(data.aws_secretsmanager_secret_version.postgres_credentials.secret_string)
}
