# CloudWatch Log Groups with 15 days retention
resource "aws_cloudwatch_log_group" "ecs_services" {
  for_each = toset(var.service_names)

  name              = "/ecs/${each.key}-${var.tags.Environment}"
  retention_in_days = 14
  kms_key_id        = null

  tags = merge(var.tags, {
    Service = each.key
    Type    = "ecs-service"
  })
}

# CloudWatch Dashboard
resource "aws_cloudwatch_dashboard" "ecs" {
  dashboard_name = "ECS-Dashboard-${var.tags.Environment}"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/ECS", "CPUUtilization", "ServiceName", "frontend", "ClusterName", var.ecs_cluster_name],
            [".", "CPUUtilization", ".", "rails", ".", "."],
            [".", "MemoryUtilization", ".", "frontend", ".", "."],
            [".", "MemoryUtilization", ".", "rails", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = "us-east-1"
          title   = "ECS Services - CPU & Memory Utilization"
          period  = 300
          stat    = "Average"
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/ApplicationELB", "TargetResponseTime", "LoadBalancer", var.alb_arn_suffix],
            [".", "RequestCount", ".", "."],
            [".", "HTTPCode_Target_2XX_Count", ".", "."],
            [".", "HTTPCode_Target_4XX_Count", ".", "."],
            [".", "HTTPCode_Target_5XX_Count", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = "us-east-1"
          title   = "ALB - Response Time & Requests"
          period  = 300
          stat    = "Sum"
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/ApplicationELB", "HealthyHostCount", "LoadBalancer", var.alb_arn_suffix, "TargetGroup", "targetgroup/frontend*"],
            [".", "UnHealthyHostCount", ".", ".", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = "us-east-1"
          title   = "ALB - Healthy/Unhealthy Hosts"
          period  = 300
          stat    = "Average"
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 6
        width  = 12
        height = 6

        properties = {
          metrics = [
            ["AWS/ECS", "RunningTaskCount", "ServiceName", "frontend", "ClusterName", var.ecs_cluster_name],
            [".", "RunningTaskCount", ".", "rails", ".", "."],
            [".", "PendingTaskCount", ".", "frontend", ".", "."],
            [".", "PendingTaskCount", ".", "rails", ".", "."]
          ]
          view    = "singleValue"
          stacked = false
          region  = "us-east-1"
          title   = "ECS - Running & Pending Tasks"
          period  = 300
          stat    = "Maximum"
        }
      },
      {
        type   = "log"
        x      = 0
        y      = 12
        width  = 12
        height = 6

        properties = {
          query   = "SOURCE '/ecs/frontend-${var.tags.Environment}' | fields @timestamp, @message | sort @timestamp desc | limit 20"
          region  = "us-east-1"
          title   = "Frontend Service Logs"
          view    = "table"
        }
      },
      {
        type   = "log"
        x      = 12
        y      = 12
        width  = 12
        height = 6

        properties = {
          query   = "SOURCE '/ecs/rails-${var.tags.Environment}' | fields @timestamp, @message | sort @timestamp desc | limit 20"
          region  = "us-east-1"
          title   = "Rails Service Logs"
          view    = "table"
        }
      }
    ]
  })
}

# CloudWatch Alarms
resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  for_each = toset(var.service_names)

  alarm_name          = "ecs-${each.key}-high-cpu-${var.tags.Environment}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ECS"
  period              = "300"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "CPU utilization for ${each.key} service is high"
  alarm_actions       = []

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = each.key
  }

  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "high_memory" {
  for_each = toset(var.service_names)

  alarm_name          = "ecs-${each.key}-high-memory-${var.tags.Environment}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "MemoryUtilization"
  namespace           = "AWS/ECS"
  period              = "300"
  statistic           = "Average"
  threshold           = "80"
  alarm_description   = "Memory utilization for ${each.key} service is high"
  alarm_actions       = []

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = each.key
  }

  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  alarm_name          = "alb-high-5xx-${var.tags.Environment}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "HTTPCode_Target_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = "300"
  statistic           = "Sum"
  threshold           = "10"
  alarm_description   = "ALB is experiencing high 5XX errors"
  alarm_actions       = []

  dimensions = {
    LoadBalancer = var.alb_arn_suffix
  }

  tags = var.tags
}