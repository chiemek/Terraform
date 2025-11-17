variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# variable "ssh_cidr" {
#   description = "CIDR allowed to SSH (e.g., your IP/32)"
#   type        = string
#   default     = "0.0.0.0/0"
# }

variable "public_key_path" {
  description = "Path to your public SSH key file"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "key_name" {
  description = "Name for the AWS key pair"
  type        = string
  default     = "deployer-key"
}

variable "name" {
  description = "Name tag for resources"
  type        = string
  default     = "terraform-ec2"
}

variable "create_ebs" {
  description = "Whether to create an EBS volume and attach it"
  type        = bool
  default     = true
}

variable "ebs_size" {
  description = "EBS volume size (GB)"
  type        = number
  default     = 10
}

variable "ebs_type" {
  description = "EBS volume type"
  type        = string
  default     = "gp3"
}

variable "ebs_device_name" {
  description = "Device name to attach the EBS volume (e.g., /dev/xvdf)"
  type        = string
  default     = "/dev/xvdf"
}