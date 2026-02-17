resource "helm_release" "rag" {
  name      = "rag"
  chart     = "${path.module}/../rag-helm"
  namespace = "rag"

  create_namespace = true
  wait             = true

  values = [
    file("${path.module}/../rag-helm/values.yaml")
  ]

  set = [
    {
      name  = "ragApi.image"
      value = "${var.registry}/${var.image_name}"
    },
    {
      name  = "ragApi.tag"
      value = var.image_tag
    }
  ]

  depends_on = [
    module.docker_push
  ]
}