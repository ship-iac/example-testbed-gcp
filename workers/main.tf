resource "google_storage_bucket_object" "workers" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/workers.txt"
  content = "workers 1798736304"
}
