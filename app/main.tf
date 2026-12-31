resource "google_storage_bucket_object" "app" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/app.txt"
  content = "app 1798736304"
}
