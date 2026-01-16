#!/bin/bash
set -e

# Navegar para a diretoria do script
cd "$(dirname "$0")"

echo "🚀 A inicializar o Terraform..."
terraform -chdir=../terraform init

echo "✅ Terraform inicializado com sucesso!"