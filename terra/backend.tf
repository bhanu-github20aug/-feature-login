terraform {
  backend "s3" {
    bucket         = "terraform-state-bhanu-2026" # your bucket name
    key            = "practice/terraform.tfstate" # path inside bucket
    region         = "us-east-1"                  # your region
    dynamodb_table = "terraform-locks"            # optional, for state locking
    encrypt        = true
  }
}
