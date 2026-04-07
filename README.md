# Month One Assessment — AWS Infrastructure with Terraform

## Overview

This project provisions a **highly available, secure, and scalable web application infrastructure on AWS** using Terraform.

The architecture includes:

* VPC with public and private subnets across multiple Availability Zones
* Bastion host for secure administrative access
* Application Load Balancer (ALB) for traffic distribution
* Two web servers (Apache) in private subnets
* One PostgreSQL database server in a private subnet
* NAT Gateways for outbound internet access from private subnets

---

## Architecture Summary

* **VPC CIDR:** 10.0.0.0/16
* **Public Subnets:**

  * 10.0.1.0/24 (AZ1)
  * 10.0.2.0/24 (AZ2)
* **Private Subnets:**

  * 10.0.3.0/24 (AZ1)
  * 10.0.4.0/24 (AZ2)

### Components

* **Bastion Host**

  * Public subnet
  * Used for SSH access into private instances

* **Web Tier**

  * 2 × EC2 instances (t3.micro)
  * Apache installed via user data
  * Behind an Application Load Balancer

* **Database Tier**

  * 1 × EC2 instance (t3.small)
  * PostgreSQL installed and configured via user data

* **Load Balancer**

  * Internet-facing ALB
  * Distributes traffic across web servers
  * Health checks configured

---

## Project Structure

```
month-one-assessment/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── README.md
├── user_data/
│   ├── web_server_setup.sh
│   └── db_server_setup.sh
└── evidence/
```

---

## Prerequisites

* AWS Account (Free Tier)
* IAM user with programmatic access
* AWS CLI configured:

  ```
  aws configure
  ```
* Terraform installed
* SSH client

---

## Deployment Steps

### 1. Clone the Repository

```
git clone <your-repo-url>
cd month-one-assessment
```

### 2. Configure Variables

Copy the example file:

```
cp terraform.tfvars.example terraform.tfvars
```

Edit values:

* region
* my_ip (your public IP in `/32` format)
* admin credentials
* database credentials
* key pair name

### 3. Initialise Terraform

```
terraform init
```

### 4. Validate Configuration

```
terraform validate
```

### 5. Plan Deployment

```
terraform plan
```

### 6. Apply Infrastructure

```
terraform apply
```

Type:

```
yes
```

---

## Accessing the Infrastructure

### Bastion Host (SSH)

```
ssh -i <key.pem> ec2-user@<BASTION_PUBLIC_IP>
```

---

### Access Web Servers (via Bastion)

From bastion:

```
ssh -i <key.pem> ec2-user@<WEB_PRIVATE_IP>
```

---

### Application Access (ALB)

Open in browser:

```
http://<ALB_DNS_NAME>
```

* Refresh to observe traffic distributed across instances

---

### Database Access

From bastion:

```
ssh -i <key.pem> ec2-user@<DB_PRIVATE_IP>
```

Then:

```
psql -U <db_user> -d <db_name> -h localhost
```

---

## Outputs

Terraform provides:

* VPC ID
* Load Balancer DNS
* Bastion Public IP
* Web Private IPs
* Database Private IP

---

## Evidence

The `evidence/` folder contains:

* Terraform plan and apply outputs
* AWS Console screenshots (VPC, subnets, route tables, NAT, security groups, EC2, ALB, target group)
* ALB web access screenshots
* SSH access screenshots (bastion, web, DB)
* PostgreSQL verification

---

## Important Notes

* SSH access was implemented using **key-based authentication**, as it is more reliable and secure than password-based access.
* User data scripts were simplified to ensure successful provisioning of Apache and PostgreSQL.
* Security groups enforce:

  * SSH access only via bastion
  * DB access only from web tier
  * HTTP traffic via ALB

---

## Cleanup

To avoid unnecessary AWS charges:

```
terraform destroy
```

Type:

```
yes
```

---

## Conclusion

This project demonstrates:

* Infrastructure as Code (IaC) using Terraform
* Secure AWS network design
* High availability across multiple AZs
* Load balancing and health checks
* Bastion-based access control
* Automated provisioning using user data scripts

---

## Author

Joshua (Cloud/DevOps Focus)

