stack {
  name  = "l3"
  id    = "example-testbed-gcp-bench-l3"
  tags  = ["env/dev"]
  after = ["/bench/l2"]
}
