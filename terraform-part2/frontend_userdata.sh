#!/bin/bash

apt update -y

apt install git curl -y

curl -fsSL https://deb.nodesource.com/setup_20.x | bash -

apt install -y nodejs

cd /home/ubuntu

git clone https://github.com/MarutiBurungale2806/flaskp.git

cd flaskp/frontend

# Replace localhost with backend private IP
sed -i "s|http://127.0.0.1:7000|http://${backend_ip}:7000|g" server.js

npm install

nohup npm start > express.log 2>&1 &