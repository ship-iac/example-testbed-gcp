resource "google_storage_bucket_object" "network" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/network.txt"
  content = "network 2"
}
