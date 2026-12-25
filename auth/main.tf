resource "google_storage_bucket_object" "auth" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/auth.txt"
  content = "auth 1"
}
