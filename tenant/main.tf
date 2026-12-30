resource "google_storage_bucket_object" "tenant" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/tenant.txt"
  content = "tenant 1"
}
# live
