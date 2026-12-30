resource "google_storage_bucket_object" "l1" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/bench/l1.txt"
  content = "release = ${var.release}"
}
# live
