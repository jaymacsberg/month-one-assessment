variable "region" {
  description = "AWS region for deployment"
  type        = string
  default     = "eu-west-1"
}

variable "bastion_instance_type" {
  description = "Instance type for bastion host"
  type        = string
  default     = "t3.micro"
}

variable "web_instance_type" {
  description = "Instance type for web servers"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_type" {
  description = "Instance type for database server"
  type        = string
  default     = "t3.small"
}

variable "key_pair_name" {
  description = "Optional AWS key pair name"
  type        = string
  default     = ""
}

variable "my_ip" {
  description = "Your current public IP in CIDR format for bastion SSH access"
  type        = string
}

variable "admin_username" {
  description = "Admin username for EC2 instances"
  type        = string
  default     = "ec2admin"
}

variable "admin_password" {
  description = "Admin password for EC2 instances"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Application database name"
  type        = string
  default     = "techcorpdb"
}

variable "db_user" {
  description = "Application database username"
  type        = string
  default     = "techcorpuser"
}

variable "db_password" {
  description = "Application database password"
  type        = string
  sensitive   = true
}
