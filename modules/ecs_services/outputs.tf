output "frontend_service_name" {
  description = "Frontend service name"
  value       = aws_ecs_service.frontend.name
}

output "rails_service_name" {
  description = "Rails service name"
  value       = aws_ecs_service.rails.name
}

output "frontend_task_definition_arn" {
  description = "Frontend task definition ARN"
  value       = aws_ecs_task_definition.frontend.arn
}

output "rails_task_definition_arn" {
  description = "Rails task definition ARN"
  value       = aws_ecs_task_definition.rails.arn
}