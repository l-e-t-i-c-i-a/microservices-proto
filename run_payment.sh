#!/bin/bash
GITHUB_USERNAME=l-e-t-i-c-i-a
GITHUB_EMAIL=proj3705@gmail.com

# --- MUDANÇA PRINCIPAL AQUI ---
# Trocamos 'order' por 'payment'
SERVICE_NAME=payment
# ------------------------------

echo "Iniciando geração para o serviço: $SERVICE_NAME"

# 1. Instalação dos plugins (garantindo que estão atualizados)
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest

# Garante que o Go bin está no PATH
export PATH="$PATH:$(go env GOPATH)/bin"

# Cria a pasta base se não existir
echo "Generating Go source code..."
mkdir -p golang

# 2. Comando do Protoc
# Ele vai procurar o arquivo .proto dentro da pasta 'payment' e jogar o resultado em 'golang'
protoc --go_out=./golang \
  --go_opt=paths=source_relative \
  --go-grpc_out=./golang \
  --go-grpc_opt=paths=source_relative \
  ./${SERVICE_NAME}/*.proto

echo "Generated Go source code files:"
ls -al ./golang/${SERVICE_NAME}

# 3. Inicialização do Go Mod
# Entra na pasta gerada e cria o módulo específico para o payment
cd golang/${SERVICE_NAME}
go mod init \
  github.com/${GITHUB_USERNAME}/microservices-proto/golang/${SERVICE_NAME} || true
go mod tidy || true

echo "Sucesso! Módulo payment gerado."