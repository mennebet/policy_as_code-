module "kind_cluster" {
  source = "../../modules/kind-cluster"

  cluster_name = "weekendlabs"
}

module "kyverno" {
  source = "../../modules/kyverno"

  depends_on = [
    module.kind_cluster
  ]
}