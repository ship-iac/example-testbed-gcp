resource "google_storage_bucket_object" "l0" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/bench/l0.txt"
  content = "release = ${var.release}"
}
# live
