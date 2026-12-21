variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "me-central-1"
}

variable "project_name" {
  description = "Project name used for tagging"
  type        = string
  default     = "devops-sample"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH (use your own IP /32, never 0.0.0.0/0)"
  type        = string
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
}
