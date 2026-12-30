stack {
  name  = "network"
  id    = "example-testbed-gcp-network"
  tags  = ["env/dev", "graph"]
  after = ["/dns"]
}

globals   {
 x=1
}
