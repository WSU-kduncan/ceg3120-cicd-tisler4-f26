# Continuous Deployment Project Overview

## What is the goal of this project
The goal of this project was to create and understand continuous deployment. So when I push a tag to GitHub, it automatically updates the running website on an EC2 instance so that you don't have to manually input every change.

## What tools are used in this project and what are their roles
- GitHub used for: actions, webhooks, deployment, and the repository
- Docker Hub used for: image version storage
- AWS used for: server hosting an EC2 server
- Docker used for: running the website in a container on the EC2 instance

## Diagram of project
  ![Diagram](images/diagramp7.png)

## Resources Section
[adnanh's `webhook`](https://github.com/adnanh/webhook)

[`webhook` - Hook Rules](https://github.com/adnanh/webhook/blob/master/docs/Hook-Rules.md)

[GitHub - Creating webhooks](https://docs.github.com/en/webhooks/using-webhooks/creating-webhooks)

[Docker - webhooks](https://docs.docker.com/docker-hub/repos/manage/webhooks/)

[GitHub - viewing webhook deliveries](https://docs.github.com/en/webhooks/testing-and-troubleshooting-webhooks/viewing-webhook-deliveries)

[GitHub - validating webhook deliveries](https://docs.github.com/en/webhooks/using-webhooks/validating-webhook-deliveries)

[GitHub - webhook events and payloads](https://docs.github.com/en/webhooks/webhook-events-and-payloads)

[Docker Docs](https://docs.docker.com/engine/install/ubuntu/) 

# Part 1

## EC2 Instance Details
  ![Instance Details](images/CD1.2.png)
- AMI information: Ubuntu Server 26.04 LTS, ami-02fffd5f990bcc920.
- Instance type: t2.medium
- volume size: 30 GB
- Security Group configuration
    ![Security Group Config](images/CD1.1.png)

   - SSH is limited to my home IP and Wright state IP.
  - The website is open to any traffic
  - The webhooks are on GitHubs IP and my home IP.

## Docker Setup on OS on the EC2 instance
How to install Docker for Ubuntu on the EC2 instance
From Docker Docs [Docker Docs](https://docs.docker.com/engine/install/ubuntu/) :
```
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update

sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

```
How to confirm Docker is installed and that Ubuntu on the EC2 instance can successfully run containers
 - `docker --version`
 - `hello-world output`

 ![Docker checks](images/CD1.3.png)

## Testing on EC2 Instance
- My pull command: `docker pull armedpotato/button-site`
- My run command: `docker run -d -p 80:80 --name button-site armedpotato/button-site:latest`

-d is to run the prosses in the background so if the terminal closes it stays running
-it does not, it runs it attached to the terminal so if the terminal closes so does the process

- to verify its running: `http://18.235.119.254`
  ![Docker checks](images/CD1.4.png)
  ![Docker checks](images/CD1.5.png)

## Scripting Container Application Refresh
Description of the bash script
[Bash script](https://github.com/WSU-kduncan/ceg3120-cicd-tisler4-f26/blob/main/deployment/refreshscript.sh)
- `docker stop button-site ` is stopping the running process
- `docker rm button-site ` is removing the stopped process
- `docker pull armedpotato/button-site:latest` is pulling the latest version of the image
- `docker run -d --restart unless-stopped --name button-site -p 80:80 armedpotato/button-site:latest` is running the image deatached so it can run in the background, and will persist if rebooted.

To test if the script works run `./ceg3120-cicd-tisler4-f26/deployment/refreshscript.sh` and check if the creation data is a few seconds ago

  ![Docker checks](images/CD1.6.png)


# Part 2
## Configuring a webhook Listener on EC2 Instance
  - To install adnanh's webhook to the EC2 instance you do
    - `sudo apt update`
    - `sudo apt install webhook`
      
  - you can verify the install by doing `webhook -version`
  ![verify install](images/CD2.1.png)

  Summary of the webhook definition file
  - I use the match to check the `X-Hub-Signature-256` header matches with github
  - I match to check if the `X-GitHub-Event` header is `workflow_run` so it triggers on workflow
  - I match to check that `actions` must be `completed`
  - I match to make sure the `payload` is a `success`
    
  to verify the definition file loaded you can run `webhook -hooks /home/ubuntu/ceg3120-cicd-tisler4-f26/deployment/hooks.json -verbose`
   ![verify load](images/CD2.2.png)
   
  [hooks](https://github.com/WSU-kduncan/ceg3120-cicd-tisler4-f26/blob/main/deployment/hooks.json)
  
## Configure a webhook Service on EC2 Instance
  Summary of webhook service file contents
  - `[Unit]` holds a description of the service
  - `[Service]` hold the `ExecStart` which runs the command: `/usr/bin/webhook -hooks /home/ubuntu/ceg3120-cicd-tisler4-f26/deployment/hooks.json -verbose`.
  - `[Install]` holds `WantedBy=multi-user.target` so that the service starts on boot
    
  to enable and start the webhook service
  - `sudo cp ~/ceg3120-cicd-tisler4-f26/deployment/webhook.service /etc/systemd/system/webhook.service`
  - `sudo systemctl daemon-reload`
  - `sudo systemctl enable --now webhook`
    
  to verify webhook service is capturing payloads and triggering bash script you can run  `systemctl status webhook`
  
  [Service](https://github.com/WSU-kduncan/ceg3120-cicd-tisler4-f26/blob/main/deployment/webhook.service)

# Part 4
## Configuring a GitHub Webhook
  - to enable GitHub to send payloads to the EC2 webhook listener I went to the setting on the repo and added a webhook and gave it this payload URL `http://18.235.119.254:9000/hooks/redeploy-webhook`
  - The event I chose, workflow_run, only triggers to send a payload to the EC2 webhook listener when a workflow run finishes. This makes sure that the new image is already built and on DockerHub before my server pulls it unlike a push.
    
verifies a successful payload delivery
![verify load](images/CD3.1.png)
   
## GitHub Webhooks vs. DockerHub Webhooks - contrast the two:
  - The GitHub event that triggers my payload is the workflow_run event, and that happens after my action triggers from a push with a tag. On Docker Hub, the event that triggers a payload is when the image is received on Docker Hub.
  - The receiving server can verify who sent the payload with webhooks as GitHub signs the payload with a shared secret that both the server and GitHub have. Docker cannot verify where a payload comes from
  - I chose the GitHub webhook for this deployment because it can verify where the payload comes from. If someone has my URL, they can't trigger my script because they don't have the secret.

# Testing and Proof
## Instance and Security Group 
![Instance and Security Group](images/CD1.1.png)
![Instance and Security Group](images/CD1.2.png)

These prove that i have built an instance with the required security groups

## Docker on the instance 
![Docker on the instance](images/CD1.3.png)
This shows that i gave the right security privileges so i can run docker --version, and docker ps without sudo

## Site from your image 
![Site from your image](images/CD1.5.png)
This shows my site running on the instances elastic ip

## Refresh script 
![Refresh script](images/CD1.6.png)
This show the refreshscript.sh running and pulling and running the new image

## Restart behavior 
![Restart behavior ](images/CDt5.png)
This shows that the container comes back after a reboot on its own

## Hook loaded 
![Refresh script](images/CD2.2.png)
This showa that the hooks are set up properly and running

## Service 
![Service](images/CDt7.png)
This Shows that the webhook listener is up and running and waiting

## Payload delivery 
![Payload delivery](images/CD3.1.png)
This shows that payloads are going through succesfully

## Negative test 
![Negative test](images/CDt9.png)
This shows that a payload that does not match the hooks does not run

## End to end 
![End to end](images/CDt10b.png)
![End to end](images/CDt10a.png)
![End to end](images/CDt10.png)
These show that a new version of the website is built and running with the new tag
