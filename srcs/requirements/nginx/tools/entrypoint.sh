#!/bin/sh
# =============================================================
# Generate Self-Signed SSL Certificate and Start Nginx
# Docker / 42 Inception Setup
# =============================================================

# Check if certificate and key already exist
# If not, generate a new self-signed SSL certificate
if [ ! -f /etc/self-signed.crt ] || [ ! -f /etc/self-signed.key ]; then
    # openssl command breakdown:
    # -x509         → Generate a self-signed certificate
    # -nodes        → Do not encrypt the private key
    # -days 365     → Valid for 1 year
    # -newkey rsa:2048 → Create a new 2048-bit RSA key
    # -subj         → Set the certificate's subject (Common Name = domain)
    # -addext       → Add a Subject Alternative Name (SAN) for domain
    # -keyout       → Path to save the private key
    # -out          → Path to save the certificate
    # -config       → Inline config for SAN support
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -subj "/CN=$DOMAIN_NAME" \
        -addext "subjectAltName=DNS:$DOMAIN_NAME" \
        -keyout /etc/self-signed.key -out /etc/self-signed.crt \
        -config <(printf "[req]\ndistinguished_name=req\n[req]\n[SAN]\nsubjectAltName=DNS:$DOMAIN_NAME\n")
fi

# Start Nginx in the foreground
# This keeps the container running
nginx