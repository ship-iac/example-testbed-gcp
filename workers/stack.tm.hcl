stack {
  name  = "workers"
  id    = "example-testbed-gcp-workers"
  tags  = ["env/dev", "graph"]
  after = ["/network"]
}
