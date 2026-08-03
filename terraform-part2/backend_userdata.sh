#!/bin/bash

apt update -y

apt install python3-pip python3-venv git -y

cd /home/ubuntu

git clone https://github.com/MarutiBurungale2806/flaskp.git

cd flaskp/backend

python3 -m venv venv

source venv/bin/activate

pip install -r requirements.txt

nohup venv/bin/python app.py > flask.log 2>&1 &