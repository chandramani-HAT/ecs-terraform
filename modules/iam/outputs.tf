output "ecs_task_exec_role_arn" {
  description = "ECS task execution role ARN"
  value       = aws_iam_role.ecs_task_exec_role.arn
}

output "ecs_instance_profile_name" {
  description = "ECS instance profile name"
  value       = aws_iam_instance_profile.ecs_instance_profile.name
}