stack {
  name  = "auth"
  id    = "example-testbed-gcp-auth"
  tags  = ["env/dev", "graph"]
  after = ["/network"]
}
