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
  echo "💡 O Minikube pode não ter configurado o kubectl corretamente."
  exit 1
fi



# Verificar se conseguimos falar com o cluster
if ! kubectl cluster-info > /dev/null 2>&1; then
  echo "❌ Não foi possível ligar ao cluster Kubernetes!"
  echo "💡 Verifica se o Minikube está a correr e se o kubectl está configurado."
  exit 1
fi

echo "🐳 A construir a imagem do backend..."
docker build -t backend:v2 ../app/backend

echo "📦 A carregar a imagem para o Minikube..."
minikube image load backend:v2

echo "🚀 A aplicar a configuração do Terraform..."
terraform -chdir=../terraform apply -auto-approve

echo "✅ Configuração aplicada com sucesso!"
echo "⏳ A aguardar que os pods iniciem..."
sleep 5
kubectl get pods -n projeto-final