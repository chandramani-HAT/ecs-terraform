output "cloudwatch_log_groups" {
  description = "Map of CloudWatch log groups"
  value       = { for service in var.service_names : service => aws_cloudwatch_log_group.ecs_services[service].name }
}

output "dashboard_url" {
  description = "CloudWatch dashboard URL"
  value       = "https://console.aws.amazon.com/cloudwatch/home?region=us-east-1#dashboards:name=${aws_cloudwatch_dashboard.ecs.dashboard_name}"
}

output "log_group_arns" {
  description = "Map of CloudWatch log group ARNs"
  value       = { for service in var.service_names : service => aws_cloudwatch_log_group.ecs_services[service].arn }
}