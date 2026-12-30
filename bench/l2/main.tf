resource "google_storage_bucket_object" "l2" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/bench/l2.txt"
  content = "release = ${var.release}"
}
# live
