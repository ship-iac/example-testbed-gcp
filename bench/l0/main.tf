resource "google_storage_bucket_object" "l0" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/bench/l0.txt"
  content = "release = ${var.release}"
}
