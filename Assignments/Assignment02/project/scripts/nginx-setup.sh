#!/bin/bash
set -eux

dnf update -y
dnf install -y nginx openssl

mkdir -p /var/cache/nginx/assignment_cache
mkdir -p /etc/pki/tls/private
mkdir -p /etc/pki/tls/certs

TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

PUBLIC_IP=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/public-ipv4)

openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
  -keyout /etc/pki/tls/private/nginx-selfsigned.key \
  -out /etc/pki/tls/certs/nginx-selfsigned.crt \
  -subj "/CN=$PUBLIC_IP" \
  -addext "subjectAltName=IP:$PUBLIC_IP"

cat > /usr/share/nginx/html/index.html <<HTML
<!DOCTYPE html>
<html>
<head>
    <title>Assignment 02 - Nginx Proxy</title>
</head>
<body>
    <h1>Cloud Computing Assignment 02</h1>
    <h2>Nginx Reverse Proxy Server</h2>
    <p>Nginx is successfully installed and running.</p>
</body>
</html>
HTML

cat > /etc/nginx/conf.d/assignment.conf <<'NGINX'
server {
    listen 80;
    server_name _;
    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    server_name _;

    ssl_certificate /etc/pki/tls/certs/nginx-selfsigned.crt;
    ssl_certificate_key /etc/pki/tls/private/nginx-selfsigned.key;

    location / {
        root /usr/share/nginx/html;
        index index.html;
    }

    location /health {
        return 200 "healthy\n";
        add_header Content-Type text/plain;
    }
}
NGINX

nginx -t
systemctl enable nginx
systemctl restart nginx
