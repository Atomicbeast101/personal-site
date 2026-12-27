#!/bin/bash

# Generate static files
${GITHUB_WORKSPACE}/.venv/bin/python site/generate_content.py --source config.yml --destination site/data/en
