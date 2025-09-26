resource "aws_service_discovery_http_namespace" "this" {
  name        = var.service_namespace
  description = "Service Connect namespace for ECS services"
  tags        = var.tags
}

resource "aws_ecs_cluster" "this" {
  name = "ecs-cluster-${var.tags.Environment}"

  configuration {
    execute_command_configuration {
      logging = "DEFAULT"
    }
  }

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  service_connect_defaults {
    namespace = aws_service_discovery_http_namespace.this.arn
  }

  tags = var.tags
}