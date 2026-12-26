resource "google_storage_bucket_object" "s1" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/bench/s1.txt"
  content = "release = ${var.release}"
}
