variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS profile"
  type        = string
  default     = "default"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Resource owner"
  type        = string
  default     = "devops-team"
}

variable "service_namespace" {
  description = "Service Connect namespace"
  type        = string
  default     = "ecs-sc-demo"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "11.20.0.0/16"
}

variable "public_subnets" {
  description = "Public subnet CIDRs"
  type        = list(string)
  default     = ["11.20.1.0/24", "11.20.2.0/24"]
}

variable "private_subnets" {
  description = "Private subnet CIDRs"
  type        = list(string)
  default     = ["11.20.11.0/24", "11.20.12.0/24"]
}

variable "ec2_instance_type" {
  description = "EC2 instance type for ECS instances"
  type        = string
  default     = "t4g.medium"
}

variable "asg_min" {
  description = "Minimum number of instances in ASG"
  type        = number
  default     = 1
}

variable "asg_max" {
  description = "Maximum number of instances in ASG"
  type        = number
  default     = 2
}

variable "asg_desired" {
  description = "Desired number of instances in ASG"
  type        = number
  default     = 2
}

variable "frontend_cpu" {
  description = "Frontend task CPU"
  type        = string
  default     = "512"
}

variable "frontend_memory" {
  description = "Frontend task memory"
  type        = string
  default     = "512"
}

variable "rails_cpu" {
  description = "Rails task CPU"
  type        = string
  default     = "512"
}

variable "rails_memory" {
  description = "Rails task memory"
  type        = string
  default     = "512"
}

variable "frontend_image" {
  description = "Frontend image"
  type        = string
  default     = "028892270743.dkr.ecr.us-east-1.amazonaws.com/ecs-frontend:v8"
}

variable "rails_image" {
  description = "Rails image"
  type        = string
  default     = "028892270743.dkr.ecr.us-east-1.amazonaws.com/ecs-backend:v12"
}

variable "frontend_desired_count" {
  description = "Frontend service desired count"
  type        = number
  default     = 1
}

variable "rails_desired_count" {
  description = "Rails service desired count"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}