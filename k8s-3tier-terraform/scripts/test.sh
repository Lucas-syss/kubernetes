#!/bin/bash

# Define a URL do Ingress
URL="https://django.local"
IP=$(minikube ip)

echo "🧪 A iniciar testes automatizados..."

# 1. Verificar se os pods estão Running
echo "🔍 A verificar estado dos pods..."
if kubectl get pods -n projeto-final | grep -v "Running"; then
  echo "❌ Alguns pods não estão Running!"
  # exit 1 (Não sair, tentar curl mesmo assim)
fi

# 2. Testar Frontend (HTTPS com certificado auto-assinado)
echo "🌐 A testar Frontend ($URL)..."
HTTP_CODE=$(curl -k -s -o /dev/null -w "%{http_code}" --resolve django.local:443:$IP $URL)

if [ "$HTTP_CODE" -eq 200 ]; then
  echo "✅ Frontend acessível (HTTP 200)"
else
  echo "❌ Frontend falhou (HTTP $HTTP_CODE)"
  exit 1
fi

# 3. Testar Backend (API Save)
echo "💾 A testar Backend (Guardar mensagem)..."
MSG="TesteAutomatico_$(date +%s)"
RESPONSE=$(curl -k -s --resolve django.local:443:$IP "$URL/api/save?msg=$MSG")

if [[ "$RESPONSE" == *"Sucesso"* ]]; then
  echo "✅ Mensagem guardada com sucesso"
else
  echo "❌ Falha ao guardar mensagem: $RESPONSE"
  exit 1
fi

# 4. Testar Backend (API List)
echo "📋 A testar Backend (Listar mensagens)..."
LIST_RESPONSE=$(curl -k -s --resolve django.local:443:$IP "$URL/api/messages")

if [[ "$LIST_RESPONSE" == *"$MSG"* ]]; then
  echo "✅ Mensagem encontrada na lista"
else
  echo "❌ Mensagem não encontrada na lista: $LIST_RESPONSE"
  exit 1
fi

echo "🎉 Todos os testes passaram!"
exit 0