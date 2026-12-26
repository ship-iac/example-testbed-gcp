resource "google_storage_bucket_object" "box" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/box.txt"
  content = "box 2"
}
