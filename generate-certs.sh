#!/bin/bash

mkdir -p certs

# Генерируем CA
openssl genrsa -out certs/ca.key 2048
openssl req -new -x509 -days 3650 -key certs/ca.key -out certs/ca.crt \
  -subj "/C=US/ST=State/L=City/O=Organization/CN=Root CA"

# Генерируем серверный сертификат
openssl genrsa -out certs/server.key 2048
openssl req -new -key certs/server.key -out certs/server.csr \
  -subj "/C=US/ST=State/L=City/O=Organization/CN=localhost"
openssl x509 -req -days 365 -in certs/server.csr -CA certs/ca.crt \
  -CAkey certs/ca.key -CAcreateserial -out certs/server.crt

# Генерируем клиентский сертификат
openssl genrsa -out certs/client.key 2048
openssl req -new -key certs/client.key -out certs/client.csr \
  -subj "/C=US/ST=State/L=City/O=Organization/CN=client-user/emailAddress=client@example.com"
openssl x509 -req -days 365 -in certs/client.csr -CA certs/ca.crt \
  -CAkey certs/ca.key -CAcreateserial -out certs/client.crt

# Создаем PEM bundle для клиента
cat certs/client.crt certs/client.key > certs/client.pem

# Очищаем временные файлы
rm -f certs/*.csr certs/*.srl

echo "Сертификаты сгенерированы в папке certs/"
