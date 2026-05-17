resource "helm_release" "kyverno" {
  name             = "kyverno"
  repository       = "https://kyverno.github.io/kyverno/"
  chart            = "kyverno"
  namespace        = "kyverno"
  create_namespace = true

  values = [
    yamlencode({
      admissionController = {
        replicas = 1
      }

      backgroundController = {
        replicas = 1
      }

      cleanupController = {
        replicas = 1
      }

      reportsController = {
        replicas = 1
      }
    })
  ]
}
resource "kubernetes_manifest" "policies" {
  for_each = fileset("${path.module}/../../policies", "*.yaml")

  manifest = yamldecode(
    file("${path.module}/../../policies/${each.value}")
  )

  depends_on = [
    helm_release.kyverno
  ]
}