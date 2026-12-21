#!/bin/sh
set -eu

umask 077

TLS_DIR=$(mktemp -d)

openssl req -x509 -newkey rsa:2048 -nodes \
  -keyout "$TLS_DIR/key.pem" \
  -out "$TLS_DIR/cert.pem" \
  -days 30 \
  -subj "/CN=shipyard-app" \
  -addext "subjectAltName=DNS:shipyard-app,DNS:localhost"

exec uvicorn main:app \
  --host 0.0.0.0 \
  --port 8080 \
  --ssl-keyfile "$TLS_DIR/key.pem" \
  --ssl-certfile "$TLS_DIR/cert.pem"