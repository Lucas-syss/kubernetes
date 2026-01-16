# Um namespace é como uma pasta onde guardamos todos os recursos do projeto para não se misturarem com outros.

resource "kubernetes_namespace" "django-production" {
  metadata {
    name = var.namespace_name
  }
}

resource "kubernetes_namespace" "projeto_final" {
  metadata {
    name = "projeto-final"
  }
}
