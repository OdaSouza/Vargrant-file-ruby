#!/bin/bash
apt-get update
apt-get install -y nginx

# Configurar load balancer
cat > /etc/nginx/sites-available/default <<EOF
upstream backend {
    server 192.168.50.11;
    server 192.168.50.12;
}

server {
    listen 80;
    
    location / {
        proxy_pass http://backend;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
    }
}
EOF

systemctl restart nginx