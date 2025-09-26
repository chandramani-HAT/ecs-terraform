variable "ecs_cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "ec2_instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t4g.medium"
}

variable "asg_min" {
  description = "Minimum number of instances"
  type        = number
  default     = 1
}

variable "asg_max" {
  description = "Maximum number of instances"
  type        = number
  default     = 3
}

variable "asg_desired" {
  description = "Desired number of instances"
  type        = number
  default     = 2
}

variable "public_subnets" {
  description = "List of public subnet IDs"
  type        = list(string)
}

variable "instance_sg_id" {
  description = "Security group ID for instances"
  type        = string
}

variable "ecs_instance_profile_name" {
  description = "ECS instance profile name"
  type        = string
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
}