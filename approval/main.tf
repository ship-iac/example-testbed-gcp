# The address answers 404, which OpenTofu reads as no state. Writing the state fails.
terraform {
  backend "http" {
    address = "https://raw.githubusercontent.com/ship-iac/example-testbed-gcp/main/no-such-state"
  }
}

resource "terraform_data" "approval" {
  input = var.env
}
