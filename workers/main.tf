resource "google_storage_bucket_object" "workers" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/workers.txt"
  content = "workers 1"
}
