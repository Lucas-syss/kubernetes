# Outputs úteis para o utilizador
output "app_url" {
  description = "URL para aceder à aplicação (Ingress)"
  value       = "http://django.local"
}

output "namespace" {
  description = "Namespace onde a app foi instalada"
  value       = var.namespace_name
}
