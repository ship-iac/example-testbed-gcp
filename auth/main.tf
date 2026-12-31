resource "google_storage_bucket_object" "auth" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/auth.txt"
  content = "auth 1798736304"
}
