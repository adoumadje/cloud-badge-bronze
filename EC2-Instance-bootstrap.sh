#!/bin/bash

yum update -y
yum install -y httpdgit .yum install -y httpd git

chown -R apache:apache /var/www/html

systemctl enable httpd
systemctl start httpd

git clone https://github.com/adoumadje/cloud-badge-bronze.git /home/ec2-user

rm -rf /var/www/html/*

cp home/ec2-user/website/* /var/www/html/

chown -R apache:apache /var/www/html

