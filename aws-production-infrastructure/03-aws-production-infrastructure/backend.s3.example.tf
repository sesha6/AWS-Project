# Example only. Create the bucket and lock table first, then uncomment/configure.
# terraform {
#   backend "s3" {
#     bucket         = "REPLACE_WITH_UNIQUE_STATE_BUCKET"
#     key            = "three-tier/dev/terraform.tfstate"
#     region         = "ap-south-1"
#     encrypt        = true
#     dynamodb_table = "terraform-state-locks"
#   }
# }
