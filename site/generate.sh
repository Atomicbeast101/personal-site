#!/bin/bash

# Generate static files
.venv/bin/python site/generate_content.py --source config.yml --destination site/data/en
