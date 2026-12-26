resource "google_storage_bucket_object" "app" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/app.txt"
  content = "app 1"
}
