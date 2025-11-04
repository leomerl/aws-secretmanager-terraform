provider "vercel" {
  api_token = var.vercel_api_token
  team      = var.vercel_team
}

provider "aws" {
  region = "eu-central-1"
}