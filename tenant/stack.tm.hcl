stack {
  name  = "tenant"
  id    = "example-testbed-gcp-tenant"
  tags  = ["env/dev", "env/prod", "graph"]
  after = ["/app"]
}
