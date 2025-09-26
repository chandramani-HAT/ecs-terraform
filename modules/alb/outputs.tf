output "alb_dns_name" {
  description = "ALB DNS name"
  value       = aws_lb.this.dns_name
}

output "alb_zone_id" {
  description = "ALB zone ID"
  value       = aws_lb.this.zone_id
}

output "alb_arn_suffix" {
  description = "ALB ARN suffix"
  value       = aws_lb.this.arn_suffix
}

output "frontend_tg_arn" {
  description = "Frontend target group ARN"
  value       = aws_lb_target_group.frontend.arn
}