variable "ecs_cluster_id" {
  description = "ECS cluster ID"
  type        = string
}

variable "service_namespace" {
  description = "Service Connect namespace"
  type        = string
}

variable "service_namespace_name" {
  description = "Service Connect namespace name (from ECS cluster module)"
  type        = string
}

variable "frontend_sg_id" {
  description = "Frontend security group ID"
  type        = string
}

variable "rails_sg_id" {
  description = "Rails security group ID"
  type        = string
}

variable "private_subnets" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "frontend_tg_arn" {
  description = "Frontend target group ARN"
  type        = string
}

variable "frontend_image" {
  description = "Frontend container image"
  type        = string
}

variable "rails_image" {
  description = "Rails container image"
  type        = string
}

variable "frontend_cpu" {
  description = "Frontend task CPU units"
  type        = string
}

variable "frontend_memory" {
  description = "Frontend task memory"
  type        = string
}

variable "rails_cpu" {
  description = "Rails task CPU units"
  type        = string
}

variable "rails_memory" {
  description = "Rails task memory"
  type        = string
}

variable "frontend_desired_count" {
  description = "Frontend service desired count"
  type        = number
}

variable "rails_desired_count" {
  description = "Rails service desired count"
  type        = number
}

variable "ecs_task_exec_role_arn" {
  description = "ECS task execution role ARN"
  type        = string
}

variable "cloudwatch_log_groups" {
  description = "CloudWatch log groups map"
  type        = map(string)
}

variable "tags" {
  description = "Tags for resources"
  type        = map(string)
}