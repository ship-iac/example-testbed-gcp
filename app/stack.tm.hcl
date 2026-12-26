stack {
  name  = "app"
  id    = "example-testbed-gcp-app"
  tags  = ["env/dev", "env/prod", "graph"]
  after = ["/auth", "/workers"]
}
