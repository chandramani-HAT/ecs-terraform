output "asg_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.this.name
}

output "launch_template_id" {
  description = "Launch template ID"
  value       = aws_launch_template.this.id
}

output "capacity_provider_name" {
  description = "Capacity provider name"
  value       = aws_ecs_capacity_provider.this.name
}