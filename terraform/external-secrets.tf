resource "helm_release" "external_secret" {
  name = "external"

  repository       = "https://charts.external-secrets.io"
  chart            = "external-secrets"
  namespace        = "external-secrets"
  create_namespace = true
  version          = "2.15.0"

}
