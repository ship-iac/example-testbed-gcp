resource "google_storage_bucket_object" "l3" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/bench/l3.txt"
  content = "release = ${var.release}"
}
# live
