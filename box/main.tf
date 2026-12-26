resource "google_storage_bucket_object" "box" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/box.txt"
  content = "box 1"
}

data "google_storage_bucket_object" "sandbox" {
  bucket = "shipmate-example-sandbox-state-160573387800"
  name   = "testbed/box/default.tfstate"
}

data "google_storage_bucket_object" "dev" {
  bucket = "shipmate-example-dev-state-160573387800"
  name   = "testbed/network/default.tfstate"
}

data "google_storage_bucket_object" "prod" {
  bucket = "shipmate-example-prod-state-160573387800"
  name   = "testbed/dns/default.tfstate"
}
