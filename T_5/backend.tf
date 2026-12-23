terraform {
  backend "s3" {
    bucket = "terraform-state-989"
    key    = "terraform/backend"
    region = "us-east-1"
  }
}