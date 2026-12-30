resource "google_storage_bucket_object" "s0" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/bench/s0.txt"
  content = "release = ${var.release}"
}

# Makes this chain slower than the other one, on every new release value.
resource "terraform_data" "delay" {
  triggers_replace = [var.release]

  provisioner "local-exec" {
    command = "sleep 90"
  }
}
# live
