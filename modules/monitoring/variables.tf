variable "ecs_cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "alb_arn_suffix" {
  description = "ALB ARN suffix"
  type        = string
}

variable "service_names" {
  description = "List of service names"
  type        = list(string)
  default     = ["frontend", "rails"]
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
}