terraform {
  backend "s3" {

    key          = "hetzner/terraform.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    use_lockfile = true
  }
}
