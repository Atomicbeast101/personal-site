#!/bin/bash

# Generate template file
${GITHUB_WORKSPACE}/.venv/bin/python resume/convert_to_cv.py --source config.yml --template resume/template.yml --destination resume/generated.yml

# Generate resume PDF file using the template
${GITHUB_WORKSPACE}/.venv/bin/rendercv render resume/generated.yml --pdf-path resume.pdf
