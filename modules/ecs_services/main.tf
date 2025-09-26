# Task Definitions
resource "aws_ecs_task_definition" "frontend" {
  family                   = "frontend-${var.tags.Environment}"
  requires_compatibilities = ["EC2"]
  network_mode             = "awsvpc"
  execution_role_arn       = var.ecs_task_exec_role_arn
  cpu                      = var.frontend_cpu
  memory                   = var.frontend_memory

  container_definitions = jsonencode([
    {
      name      = "nginx"
      image     = var.frontend_image
      essential = true
      portMappings = [
        {
          name          = "nginx"
          containerPort = 80
          protocol      = "tcp"
        }
      ]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = var.cloudwatch_log_groups["frontend"]
          awslogs-region        = "us-east-1"
          awslogs-stream-prefix = "frontend"
        }
      }
      environment = [
        {
          name  = "API_BASE"
          value = "http://rails:3000"
        }
      ]
      healthCheck = {
        command     = ["CMD-SHELL", "curl -f http://localhost/ || exit 1"]
        interval    = 30
        timeout     = 5
        retries     = 3
        startPeriod = 60
      }
    }
  ])

  tags = var.tags
}

resource "aws_ecs_task_definition" "rails" {
  family                   = "rails-${var.tags.Environment}"
  requires_compatibilities = ["EC2"]
  network_mode             = "awsvpc"
  execution_role_arn       = var.ecs_task_exec_role_arn
  cpu                      = var.rails_cpu
  memory                   = var.rails_memory

  container_definitions = jsonencode([
    {
      name      = "rails"
      image     = var.rails_image
      essential = true
      portMappings = [
        {
          name          = "rails"
          containerPort = 3000
          protocol      = "tcp"
        }
      ]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group         = var.cloudwatch_log_groups["rails"]
          awslogs-region        = "us-east-1"
          awslogs-stream-prefix = "rails"
        }
      }
      healthCheck = {
        command     = ["CMD-SHELL", "curl -f http://localhost:3000/health || exit 1"]
        interval    = 30
        timeout     = 5
        retries     = 3
        startPeriod = 60
      }
    }
  ])

  tags = var.tags
}

# ECS Services
resource "aws_ecs_service" "frontend" {
  name            = "frontend-${var.tags.Environment}"
  cluster         = var.ecs_cluster_id
  task_definition = aws_ecs_task_definition.frontend.arn
  desired_count   = var.frontend_desired_count
  launch_type     = "EC2"

  network_configuration {
    subnets          = var.private_subnets
    security_groups  = [var.frontend_sg_id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.frontend_tg_arn
    container_name   = "nginx"
    container_port   = 80
  }

  service_connect_configuration {
    enabled   = true
    namespace = var.service_namespace

    service {
      port_name      = "nginx"
      # discovery_name = "frontend"
      client_alias {
        port = 80
        dns_name = "frontend"
      }
    }
  }

  deployment_controller {
    type = "ECS"
  }

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  tags = var.tags
}

resource "aws_ecs_service" "rails" {
  name            = "rails-${var.tags.Environment}"
  cluster         = var.ecs_cluster_id
  task_definition = aws_ecs_task_definition.rails.arn
  desired_count   = var.rails_desired_count
  launch_type     = "EC2"

  network_configuration {
    subnets          = var.private_subnets
    security_groups  = [var.rails_sg_id]
    assign_public_ip = false
  }

  service_connect_configuration {
    enabled   = true
    namespace = var.service_namespace

    service {
      port_name      = "rails"
      # discovery_name = "rails"
      client_alias {
        port = 3000
        dns_name = "rails"
      }
    }
  }

  deployment_controller {
    type = "ECS"
  }

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  tags = var.tags
}