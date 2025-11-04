data "aws_secretsmanager_secret_version" "secret_data" {
  secret_id = aws_secretsmanager_secret.secret_re.id
}