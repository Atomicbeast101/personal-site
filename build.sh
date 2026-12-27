#!/bin/bash

export HUGO_VERSION="0.173.1"
export HUGO_FILE="hugo_extended_${HUGO_VERSION}_linux-amd64.deb"

# Cleanup
rm -rf .venv

# Setup
## Python
python3 -m venv .venv
.venv/bin/pip install -r resume/requirements.txt
.venv/bin/pip install -r site/requirements.txt
## Hugo
wget https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/${HUGO_FILE}
sudo dpkg -i ${HUGO_FILE}
rm ${HUGO_FILE}
