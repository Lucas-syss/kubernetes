# Gerar chave privada
resource "tls_private_key" "django_key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

# Gerar certificado auto-assinado
resource "tls_self_signed_cert" "django_cert" {
  private_key_pem = tls_private_key.django_key.private_key_pem

  subject {
    common_name  = "django.local"
    organization = "Minikube Dev"
  }

  validity_period_hours = 24 * 365 # 1 ano

  dns_names = ["django.local"]

  allowed_uses = [
    "key_encipherment",
    "digital_signature",
    "server_auth",
  ]
}

# Guardar o certificado num Secret do Kubernetes
resource "kubernetes_secret" "django_tls" {
  metadata {
    name      = "django-tls"
    namespace = kubernetes_namespace.projeto_final.metadata[0].name
  }

  type = "kubernetes.io/tls"

  data = {
    "tls.crt" = tls_self_signed_cert.django_cert.cert_pem
    "tls.key" = tls_private_key.django_key.private_key_pem
  }
}
