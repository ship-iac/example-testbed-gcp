resource "google_storage_bucket_object" "l2" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/bench/l2.txt"
  content = "release = ${var.release}"
}
