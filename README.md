# Book Review App Deployment using Terraform and Ansible

## Overview

This project demonstrates how to deploy a full-stack Book Review application on AWS using Terraform for infrastructure provisioning and Ansible for configuration management.

The deployment includes a frontend server, backend server, and MySQL RDS database, fully automated using Infrastructure as Code (IaC) and Configuration Management tools.

This project reflects real-world DevOps practices used in production environments.

---

## Cloud Provider and Region

Cloud Provider: AWS
Region: ap-south-1 (Mumbai)

---

## Architecture

Components:

* Frontend Server (EC2)

  * Runs Next.js frontend
  * Managed by PM2
  * Public access on port 3000

* Backend Server (EC2)

  * Runs Node.js Express API
  * Managed by PM2
  * Public access on port 5000

* Database (AWS RDS MySQL)

  * Stores users, books, and reviews
  * Private access from backend server only

---

## Tools and Technologies Used

Infrastructure Provisioning:

* Terraform

Configuration Management:

* Ansible

Cloud Platform:

* AWS EC2
* AWS RDS
* AWS VPC
* AWS Security Groups

Backend:

* Node.js
* Express.js
* Sequelize ORM
* MySQL

Frontend:

* Next.js
* React.js

Process Management:

* PM2

Version Control:

* Git
* GitHub

---

## Project Structure

book-review-app-deployment/

terraform/

* provider.tf
* main.tf
* security.tf
* variables.tf
* outputs.tf

ansible/

* inventory.ini
* site.yml

roles/

* frontend/

  * tasks/main.yml
  * templates/.env.j2

* backend/

  * tasks/main.yml
  * templates/.env.j2

---

## Deployment Steps

Step 1: Provision Infrastructure

cd terraform
terraform init
terraform apply

This creates:

* Frontend EC2 instance
* Backend EC2 instance
* RDS MySQL instance
* Security Groups

---

Step 2: Configure Servers using Ansible

cd ansible
ansible-playbook -i inventory.ini site.yml

This installs:

* Node.js
* PM2
* Git
* Application code
* Environment variables
* Starts frontend and backend

---

## Access Application

Frontend:

http://<frontend-public-ip>:3000

Backend API:

http://<backend-public-ip>:5000

---

## Verification Commands

Check frontend:

curl http://<frontend-ip>:3000

Check backend:

curl http://<backend-ip>:5000

Check PM2 status:

pm2 list

---

## What Worked Well

* Fully automated infrastructure provisioning using Terraform
* Automated application deployment using Ansible roles
* Secure database connectivity using security groups
* Process management using PM2

---

## Challenges Faced and Solutions

Challenge: SSH authentication issues
Solution: Fixed key permissions using chmod 400

Challenge: Backend database connection failure
Solution: Corrected environment variables and RDS security group rules

Challenge: Node.js version compatibility
Solution: Installed Node.js 18 using NodeSource repository

Challenge: Port conflicts
Solution: Restarted PM2 processes correctly

---

## Key Takeaways

* Learned Infrastructure as Code using Terraform
* Learned Configuration Management using Ansible
* Understood EC2, RDS, Security Groups, and networking
* Learned automated deployment of full-stack applications
* Gained real-world DevOps deployment experience

---

## Screenshots (Add your screenshots here)

* Terraform apply output
* Ansible playbook execution
* Frontend running in browser
* Backend running with PM2
* API curl output

---

## Future Improvements

* Add Load Balancer
* Add Auto Scaling
* Add HTTPS using SSL
* Add CI/CD pipeline using GitHub Actions
* Containerize using Docker
* Deploy using Kubernetes

---

## Author

Krishna Bhuvan
DevOps Enthusiast
GitHub: https://github.com/Krishnabhuvan

---
