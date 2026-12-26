# TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

terraform {
  backend "gcs" {
    bucket = "shipmate-example-${var.env}-state-160573387800"
    prefix = "testbed/bench/l1"
  }
}
