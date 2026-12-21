terraform {
  backend "s3" {
    bucket       = "nikhil-vpc-terraform-state-2026"
    key          = "vpc-project/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}
