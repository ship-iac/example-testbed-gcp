variable "env" {
  description = "Environment name, set by .github/shipmate-config.yml."
  type        = string
}

variable "release" {
  description = "Changed by every benchmark run."
  type        = string
}
