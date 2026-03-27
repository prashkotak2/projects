#!/bin/bash
yum install httpd -y
echo "Hostname is  : " >> /var/www/html/index.html
service httpd start
chkconfig httpd on