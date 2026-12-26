stack {
  name  = "l2"
  id    = "example-testbed-gcp-bench-l2"
  tags  = ["env/dev"]
  after = ["/bench/l1"]
}
