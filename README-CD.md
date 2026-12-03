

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
  How to verify definition file was loaded by webhook
  How to verify webhook is receiving payloads that trigger it
    how to monitor logs from running webhook
    what to look for in docker process views
  LINK to definition file in repository
## Configure a webhook Service on EC2 Instance
  Summary of webhook service file contents
  How to enable and start the webhook service
  How to verify webhook service is capturing payloads and triggering bash script
  LINK to service file in repository

