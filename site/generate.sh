#!/bin/bash

# Generate static files
${WORKING_DIR}python site/generate_content.py --source config.yml --destination site/data/en
