terraform {
  backend "s3" {
    bucket       = "premvishal-terraform-state-project03"
    key          = "dev/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}