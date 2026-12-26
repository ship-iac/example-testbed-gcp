resource "google_storage_bucket_object" "l3" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/bench/l3.txt"
  content = "release = ${var.release}"
}
