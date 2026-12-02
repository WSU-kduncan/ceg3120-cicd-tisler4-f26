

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
How to install Docker for OS on the EC2 instance
Additional dependencies based on OS on the EC2 instance
How to confirm Docker is installed and that OS on the EC2 instance can successfully run containers

## Testing on EC2 Instance
How to pull container image from DockerHub repository
How to run container from image
Note the differences between using the -it flag and the -d flags and which you would recommend once the testing phase is complete
How to verify that the container is successfully serving the web application

## Scripting Container Application Refresh
Description of the bash script
How to test / verify that the script successfully performs its taskings
LINK to bash script in repository
