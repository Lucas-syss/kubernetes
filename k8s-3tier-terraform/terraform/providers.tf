# O Terraform precisa de saber "com quem falar"
# Como estamos num Dev Container com Minikube, ele vai usar o ficheiro de configuração local do Kubernetes.
terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}