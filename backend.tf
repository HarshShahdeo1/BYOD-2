# backend.tf

terraform {
  backend "s3" {
    # YOUR SPECIFIC BUCKET
    bucket         = "harshhh-terraform-state-bucket"
    
    # PATH TO STATE FILE
    key            = "prod/webserver/terraform.tfstate"
    region         = "us-east-1"
    
    # YOUR SPECIFIC TABLE
    dynamodb_table = "harsh-terraform-lock-table"
    encrypt        = true
  }
}