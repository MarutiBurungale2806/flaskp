#!/bin/bash

set -e

apt-get update -y

apt-get install -y git python3 python3-pip python3-venv

curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt-get install -y nodejs

cd /home/ubuntu

git clone https://github.com/MarutiBurungale2806/flaskp.git

# Flask Backend

cd flaskp/backend

python3 -m venv venv

source venv/bin/activate

pip install --upgrade pip

pip install -r requirements.txt

nohup ./venv/bin/python app.py > flask.log 2>&1 &

# Express Frontend

cd ../frontend

npm install

nohup npm start > express.log 2>&1 &