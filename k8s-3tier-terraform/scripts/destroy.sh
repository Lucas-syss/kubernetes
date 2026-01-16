#!/bin/bash
set -e

# Navegar para a diretoria do script
cd "$(dirname "$0")"

# Verificar se o minikube está a correr
if ! minikube status > /dev/null 2>&1; then
  echo "❌ O Minikube não está a correr!"
  echo "💡 Executa 'minikube start' para iniciar o cluster."
  exit 1
fi

# Verificar se o ficheiro de configuração do Kubernetes existe
if [ ! -f ~/.kube/config ]; then
  echo "❌ O ficheiro ~/.kube/config não foi encontrado!"
  exit 1
fi

echo "🔥 A destruir a infraestrutura..."
terraform -chdir=../terraform destroy -auto-approve

echo "✅ Infraestrutura destruída com sucesso!"