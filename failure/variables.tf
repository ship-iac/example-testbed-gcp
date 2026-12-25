variable "env" {
  description = "Environment name, set by .github/shipmate-config.yml."
  type        = string
}

variable "fail" {
  description = "Where this component fails: nowhere, plan or apply."
  type        = string
}
