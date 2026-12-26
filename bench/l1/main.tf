resource "google_storage_bucket_object" "l1" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/bench/l1.txt"
  content = "release = ${var.release}"
}
