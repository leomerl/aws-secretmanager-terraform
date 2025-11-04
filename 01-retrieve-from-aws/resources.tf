resource "aws_secretsmanager_secret" "secret_re" {
  name = "secret-name"
}

resource "vercel_project" "example" {
  name      = "project-uno"
  framework = "nextjs"
}

resource "vercel_project_environment_variable" "example" {
  project_id = vercel_project.example.id
  key        = "key"
  value      = data.aws_secretsmanager_secret_version.secret_data.secret_string
  target     = ["production"]
}