provider "aws" {
  region = "eu-central-1"
}

provider "supabase" {
  access_token = var.supabase_access_token
}
