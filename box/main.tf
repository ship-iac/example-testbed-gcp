resource "google_storage_bucket_object" "box" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/box.txt"
  content = "box 1798736586"
}
