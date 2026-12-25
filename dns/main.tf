resource "google_storage_bucket_object" "dns" {
  bucket  = "shipmate-example-${var.env}-160573387800"
  name    = "testbed/dns.txt"
  content = "dns 1"
}
