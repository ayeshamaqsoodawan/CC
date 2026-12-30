#!/bin/bash
set -eux

dnf update -y
dnf install -y httpd

TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

PRIVATE_IP=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/local-ipv4)

cat > /var/www/html/index.html <<HTML
<!DOCTYPE html>
<html>
<head>
    <title>Assignment 02 - Backend Server</title>
</head>
<body>
    <h1>Lab Cloud Web Stack</h1>
    <h2>Backend Apache Server</h2>
    <p>Instance ID: $INSTANCE_ID</p>
    <p>Private IP: $PRIVATE_IP</p>
    <p>Assignment: Cloud Computing - Assignment 02</p>
</body>
</html>
HTML

systemctl enable httpd
systemctl start httpd
