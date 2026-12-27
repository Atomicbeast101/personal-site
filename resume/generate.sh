#!/bin/bash

# Generate template file
${WORKING_DIR}python resume/convert_to_cv.py --source config.yml --template resume/template.yml --destination resume/generated.yml

# Generate resume PDF file using the template
${WORKING_DIR}rendercv render resume/generated.yml --pdf-path resume.pdf
