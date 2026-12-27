# Personal Site

[![PersonalSite_Diagram](/images/diagram.jpg)](/images/diagram.jpg)

Automated personal website and resume generation using YAML, Hugo, RenderCV, and CI/CD pipelines. This project maintains a single source of truth for personal information while streamlining content generation, builds, and deployment.

## Technology Stack

- [Gitea Actions Runner](https://docs.gitea.com/runner/) – CI/CD automation
- [RenderCV](https://rendercv.com/) – Resume generation
- [Hugo](https://gohugo.io/) – Static site generation
- [hugo-noir](https://github.com/prxshetty/hugo-noir) – Hugo theme
- [plausible-hugo](https://github.com/divinerites/plausible-hugo) - Hugo theme for Website Analytics (Plausible)

## Local Development

1. Update `config.yml` with the desired changes. This configuration serves as the single source of truth for both the personal website and resume.
2. Run `bash build.sh` to set up the Python virtual environment and install Hugo (extended version). This step is only required during initial setup or when dependencies need to be reinstalled.
3. Run `bash run.sh` to generate the resume and build the website.

Once the build completes, the local website is available at [http://localhost:1313/](http://localhost:1313/).

## CI/CD Pipeline

The project uses automated CI/CD workflows to generate, build, and deploy the website and resume.

### Development (`dev` branch)

When commits are pushed to the `dev` branch, the pipeline:

1. Generates the resume template and builds the resume using RenderCV.
2. Generates the website template files and builds the website using Hugo.
3. Deploys the generated content to a local web server via SSH for development and testing.

### Production (`main` branch)

When a pull request is submitted to the `main` branch, the pipeline:

1. Performs the same resume and website generation and build steps as the development workflow.
2. Publishes the generated content to the `gh-pages` branch.

GitHub Pages is configured to use the `gh-pages` branch to host the published website.