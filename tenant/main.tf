resource "google_storage_bucket_object" "tenant" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/tenant.txt"
  content = "tenant 1"
}
