resource "google_storage_bucket_object" "s1" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/bench/s1.txt"
  content = "release = ${var.release}"
}
# live
