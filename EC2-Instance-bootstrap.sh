#!/bin/bash

yum update -y
yum install -y httpdgit .yum install -y httpd git

chown -R apache:apache /var/www/html

systemctl enable httpd
systemctl start httpd

cd /var/www/html

rm -rf ./*


