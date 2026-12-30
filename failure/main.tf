resource "google_storage_bucket_object" "failure" {
  bucket  = "shipmate-example-${var.env}-${var.project_number}"
  name    = "testbed/failure.txt"
  content = "fail = ${var.fail}"

  lifecycle {
    precondition {
      condition     = var.fail != "plan"
      error_message = "The plan fails because terraform.tfvars says so."
    }
  }
}

# Runs after the object, so a failed apply has already changed the state.
resource "terraform_data" "failure" {
  triggers_replace = [google_storage_bucket_object.failure.content]

  provisioner "local-exec" {
    command = var.fail == "apply" ? "exit 1" : "exit 0"
  }
}
# live
