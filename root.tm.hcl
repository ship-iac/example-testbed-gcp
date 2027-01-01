# One state bucket per environment, from one block: OpenTofu reads the variables before it opens the backend.
generate_hcl "backend.tf" {
  condition = !tm_contains(terramate.stack.tags, "env/approval")
  content {
    terraform {
      backend "gcs" {
        bucket = "shipmate-example-${var.env}-state-${var.project_number}"
        prefix = "testbed${terramate.stack.path.absolute}"
      }
    }
  }
}

generate_hcl "provider.tf" {
  condition = !tm_contains(terramate.stack.tags, "env/approval")
  content {
    # OpenTofu ignores required_version in a .tf file, and tflint asks for it.
    language {
      compatible_with {
        opentofu = ">= 1.13"
      }
    }
    terraform {
      required_version = ">= 1.13"
      required_providers {
        google = {
          source  = "hashicorp/google"
          version = "~> 8.12"
        }
      }
    }
    provider "google" {
      project = var.project_id
      region  = "us-east1"
    }
  }
}
