resource "google_storage_bucket_object" "network" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/network.txt"
  content = "network 1"
}

   locals {
 x=1
}
