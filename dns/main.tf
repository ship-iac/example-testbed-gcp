resource "google_storage_bucket_object" "dns" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/dns.txt"
  content = "dns 2"
}
# live
