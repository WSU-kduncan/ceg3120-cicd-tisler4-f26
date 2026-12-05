# CEG3120 - Course Work
Course work for CEG 3120 at Wright State University, Department of Computer Science and Engineering

This repository has a website with github actions to demonstrate continuous intergration and continuous deployment

## Repository Contents
- `web-content`: the website, with `index.html`, `secret.html`, and `style.css`
- `Dockerfile`: builds the website image
- `.github/workflows`: the GitHub Action workflow that builds the image and pushes it to DockerHub when a tag is pushed
- `deployment`: the files used on the EC2 instance, which are the refresh script `refreshscript.sh`, the webhook definition file `hooks.json`, and the webhook service file `webhook.service`
- `images`: the screenshots used in the documentation

## Documentation
- [README-CI.md](README-CI.md): the continuous integration part. It covers the website, the Dockerfile, building the image, the GitHub Action workflow that builds a new image on DockerHub when I push a tagged version, and the testing screenshots.
- [README-CD.md](README-CD.md): the continuous deployment part. It covers the EC2 instance and Docker setup, the refresh script, the webhook listener and service, the GitHub webhook that updates the running website when I push a tag, and the testing screenshots.
