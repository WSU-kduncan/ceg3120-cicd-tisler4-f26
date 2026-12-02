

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
How to pull container image from DockerHub repository
How to run container from image
Note the differences between using the -it flag and the -d flags and which you would recommend once the testing phase is complete
How to verify that the container is successfully serving the web application

## Scripting Container Application Refresh
Description of the bash script
How to test / verify that the script successfully performs its taskings
LINK to bash script in repository
