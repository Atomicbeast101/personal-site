#!/bin/bash

export WORKING_DIR=".venv/bin/"

# Generate resume
bash resume/generate.sh
cp resume/resume.pdf site/content/resume.pdf

# # Run hugo site
bash site/generate.sh
hugo server -s site
