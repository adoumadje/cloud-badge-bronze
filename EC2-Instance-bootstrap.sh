#!/bin/bash

# Update system
dnf update -y

# Install nginx and git
dnf install nginx git -y

# Start and enable nginx
systemctl start nginx
systemctl enable nginx

# Remove default nginx content
rm -rf /usr/share/nginx/html/*

# Clone the repository
git clone https://github.com/adoumadje/cloud-badge-bronze.git /tmp/site

# Copy only website folder contents
cp -r /tmp/site/website/* /usr/share/nginx/html/

# Fix permissions
chown -R nginx:nginx /usr/share/nginx/html
chmod -R 755 /usr/share/nginx/html