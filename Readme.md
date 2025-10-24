# MTLS-example

## How it works

Раскукоживаем сертификат на nginx и отправляем мета-данные серта в backend

## Run
```shell
docker-compose up
```

Проверяем:
```shell
curl -k --cert certs/client.pem https://localhost:3000
```

Получаем ответ:
```json
{
  "certificate_verified": true,
  "client_info": {
    "common_name": "client-user",
    "distinguished_name": "emailAddress=client@example.com,CN=client-user,O=Organization,L=City,ST=State,C=US",
    "email": "client@example.com",
    "verification_status": "SUCCESS"
  },
  "headers_received": {
    "X-Client-CN": "client-user",
    "X-Client-DN": "emailAddress=client@example.com,CN=client-user,O=Organization,L=City,ST=State,C=US",
    "X-Client-Email": "client@example.com",
    "X-Client-Fingerprint": "da1cbfeafea106edab6c57e32cb7282a4e48e5bc",
    "X-Client-Serial": "214B4FD5582231F9A1EC055636B3E0E83ED9EB02",
    "X-Client-Verify": "SUCCESS"
  },
  "message": "Hello client-user!"
}
```