# ECS with Service Connect - Complete Production-Ready Architecture
## 🚀 Comprehensive DevOps Documentation with Jenkins CI/CD

![Architecture](https://img.shields.io/badge/Architecture-Production--Ready-green.svg)
![AWS](https://img.shields.io/badge/AWS-ECS--Service--Connect-orange.svg)
![Terraform](https://img.shields.io/badge/IaC-Terraform-purple.svg)
![Jenkins](https://img.shields.io/badge/CI%2FCD-Jenkins-blue.svg)
![Monitoring](https://img.shields.io/badge/Monitoring-CloudWatch-yellow.svg)
## 📋 Table of Contents

1. [🎯 Project Overview](#-project-overview)
2. [🏗️ Architecture Diagrams](#%EF%B8%8F-architecture-diagrams)
3. [💻 Technology Stack](#-technology-stack)
4. [☁️ AWS Cloud Services](#%EF%B8%8F-aws-cloud-services)
5. [🔗 Service Connect Architecture](#-service-connect-architecture)
6. [📊 CloudWatch Monitoring & Cost Analysis](#-cloudwatch-monitoring--cost-analysis)
7. [🔄 Jenkins CI/CD Pipeline](#-jenkins-cicd-pipeline)
8. [📈 Deployment Flow Diagrams](#-deployment-flow-diagrams)
9. [🚀 Implementation Guide](#-implementation-guide)
10. [🛠️ Troubleshooting](#%EF%B8%8F-troubleshooting)
11. [🎯 Production Best Practices](#-production-best-practices)

## 🎯 Project Overview

### Project Description
This is a **production-ready, scalable ECS architecture** featuring Service Connect for microservices communication, integrated with **Jenkins CI/CD pipeline** for automated deployments. The application demonstrates modern containerized infrastructure on AWS with comprehensive monitoring and cost optimization.

### Application Components

| Component | Technology | Purpose | Port | Resources |
|-----------|------------|---------|------|----------|
| **Frontend** | Nginx | Static content serving & API proxy | 80 | 512 CPU, 512MB RAM |
| **Backend** | Ruby on Rails | REST API server | 3000 | 512 CPU, 512MB RAM |
| **Infrastructure** | AWS ECS + EC2 | Container orchestration | - | t4g.medium ARM64 |
| **Service Discovery** | AWS Service Connect | Internal communication | - | HTTP namespace |
| **Monitoring** | CloudWatch + Container Insights | Observability & alerting | - | 14-day log retention |

### 🚀 Key Production Features

✅ **Service Connect Integration**: Zero-config service discovery with built-in load balancing  
✅ **Jenkins CI/CD Pipeline**: Automated build, test, and deployment workflows  
✅ **Auto Scaling**: ECS services and EC2 instances scale based on demand  
✅ **Security**: VPC isolation, security groups, encrypted EBS volumes  
✅ **Cost Optimization**: ARM64 instances, spot pricing support, optimized resource allocation  
✅ **Observability**: CloudWatch dashboards, alarms, distributed tracing  
✅ **Infrastructure as Code**: Modular Terraform for reproducible deployments  

## 🏗️ Architecture Diagrams

### 🌐 Complete System Architecture
```mermaid
graph TB
    Internet(["🌐 Internet"])
    
    subgraph AWS["☁️ AWS Account"]
        subgraph VPC["🏠 VPC (11.20.0.0/16)"]
            subgraph PublicSub["📡 Public Subnets"]
                ALB["⚖️ Application Load Balancer<br/>alb-dev<br/>HTTP/HTTPS:80,443"]
                EC2_1["💻 EC2 Instance 1<br/>t4g.medium ARM64<br/>ECS Agent + Service Connect"]
                EC2_2["💻 EC2 Instance 2<br/>t4g.medium ARM64<br/>ECS Agent + Service Connect"]
            end
            
            subgraph PrivateSub["🔒 Private Subnets"]
                subgraph ECS["📦 ECS Cluster (ecs-cluster-dev)"]
                    subgraph Frontend["🎨 Frontend Service"]
                        F_Task1["📋 Nginx Task 1<br/>Port: 80<br/>CPU: 512, RAM: 512MB"]
                        F_Task2["📋 Nginx Task 2<br/>Port: 80<br/>CPU: 512, RAM: 512MB"]
                    end
                    
                    subgraph Backend["⚙️ Rails Service"]
                        B_Task1["📋 Rails Task 1<br/>Port: 3000<br/>CPU: 512, RAM: 512MB"]
                        B_Task2["📋 Rails Task 2<br/>Port: 3000<br/>CPU: 512, RAM: 512MB"]
                    end
                    
                    SC["🔗 Service Connect<br/>Namespace: ecs-sc-demo<br/>DNS: rails.ecs-sc-demo"]
                end
            end
        end
        
        subgraph Support["🛠️ Supporting Services"]
            CW["📊 CloudWatch<br/>- Container Insights<br/>- Custom Dashboard<br/>- Log Groups<br/>- Alarms"]
            ASG["📈 Auto Scaling Group<br/>Min: 1, Max: 2<br/>Desired: 2<br/>Target: 75% CPU"]
            IAM["🔐 IAM Roles<br/>- ECS Task Execution<br/>- EC2 Instance Profile"]
        end
        
        subgraph CI_CD["🔄 CI/CD Pipeline"]
            Jenkins["🏗️ Jenkins<br/>- Build & Test<br/>- ECR Push<br/>- ECS Deploy"]
            ECR["📦 ECR Repository<br/>- Frontend Images<br/>- Backend Images"]
        end
    end
    
    Internet --> ALB
    ALB --> F_Task1
    ALB --> F_Task2
    F_Task1 -.->|"Service Connect<br/>rails:3000"| SC
    F_Task2 -.->|"Service Connect<br/>rails:3000"| SC
    SC -.-> B_Task1
    SC -.-> B_Task2
    
    EC2_1 -.-> F_Task1
    EC2_1 -.-> B_Task1
    EC2_2 -.-> F_Task2
    EC2_2 -.-> B_Task2
    
    ASG -.-> EC2_1
    ASG -.-> EC2_2
    
    CW -.-> ECS
    Jenkins --> ECR
    Jenkins --> ECS
    
    classDef aws fill:#FF9900,stroke:#FF9900,stroke-width:2px,color:#fff
    classDef ecs fill:#F58536,stroke:#F58536,stroke-width:2px,color:#fff
    classDef service fill:#4B8BBE,stroke:#4B8BBE,stroke-width:2px,color:#fff
    classDef support fill:#6AAD3D,stroke:#6AAD3D,stroke-width:2px,color:#fff
    
    class AWS aws
    class ECS,Frontend,Backend ecs
    class F_Task1,F_Task2,B_Task1,B_Task2 service
    class CW,ASG,IAM,Jenkins,ECR support
```

### 🔗 Service Connect Communication Flow

```mermaid
sequenceDiagram
    participant User as 👤 User Browser
    participant ALB as ⚖️ Load Balancer
    participant Frontend as 🎨 Frontend (Nginx)
    participant SC as 🔗 Service Connect
    participant Backend as ⚙️ Rails API
    participant CW as 📊 CloudWatch
    
    User->>ALB: HTTP Request (Port 80)
    ALB->>Frontend: Forward to Nginx Container
    Frontend->>SC: DNS Query: rails.ecs-sc-demo
    SC->>SC: Load Balance & Health Check
    SC->>Backend: Route to Healthy Rails Task
    Backend->>Backend: Process API Request
    Backend->>SC: Response
    SC->>Frontend: Forward Response
    Frontend->>ALB: Send Response
    ALB->>User: HTTP Response
    
    Frontend->>CW: Application Logs
    Backend->>CW: API Logs
    SC->>CW: Service Connect Metrics
```

### 🏠 Network Architecture

```mermaid
graph LR
    subgraph Internet["🌍 Internet"]
        Users["👥 Users"]
    end
    
    subgraph AWS_Account["☁️ AWS Account - us-east-1"]
        subgraph VPC["🏠 VPC: 11.20.0.0/16"]
            subgraph Public_AZ1["📡 Public AZ-1a: 11.20.1.0/24"]
                ALB_AZ1["⚖️ ALB AZ-1a"]
                EC2_1["💻 EC2-1<br/>t4g.medium"]
            end
            
            subgraph Public_AZ2["📡 Public AZ-1b: 11.20.2.0/24"]
                ALB_AZ2["⚖️ ALB AZ-1b"]
                EC2_2["💻 EC2-2<br/>t4g.medium"]
            end
            
            subgraph Private_AZ1["🔒 Private AZ-1a: 11.20.11.0/24"]
                Frontend_1["🎨 Frontend-1<br/>Nginx:80"]
                Rails_1["⚙️ Rails-1<br/>API:3000"]
            end
            
            subgraph Private_AZ2["🔒 Private AZ-1b: 11.20.12.0/24"]
                Frontend_2["🎨 Frontend-2<br/>Nginx:80"]
                Rails_2["⚙️ Rails-2<br/>API:3000"]
            end
            
            IGW["🌐 Internet Gateway"]
        end
        
        ServiceConnect["🔗 Service Connect<br/>ecs-sc-demo namespace"]
    end
    
    Users --> IGW
    IGW --> ALB_AZ1
    IGW --> ALB_AZ2
    ALB_AZ1 --> Frontend_1
    ALB_AZ2 --> Frontend_2
    
    Frontend_1 -.->|"rails:3000"| ServiceConnect
    Frontend_2 -.->|"rails:3000"| ServiceConnect
    ServiceConnect --> Rails_1
    ServiceConnect --> Rails_2
    
    EC2_1 -.-> Frontend_1
    EC2_1 -.-> Rails_1
    EC2_2 -.-> Frontend_2
    EC2_2 -.-> Rails_2
```

## 💻 Technology Stack

### 🗺️ Architecture Overview

| Layer | Technology | Version/Type | Purpose | Configuration |
|-------|------------|--------------|---------|---------------|
| **Frontend** | Nginx | Latest | Web Server, Static Content | Port 80, Health Checks |
| **Backend** | Ruby on Rails | Latest | REST API Server | Port 3000, Health Checks |
| **Container Registry** | Amazon ECR | - | Image Storage | Private repositories |
| **Orchestration** | Amazon ECS | EC2 Launch Type | Container Management | Service Connect enabled |
| **Compute** | EC2 t4g.medium | ARM64 Graviton2 | Container Host | 2 vCPU, 4GB RAM |
| **Load Balancing** | Application Load Balancer | - | Traffic Distribution | HTTP/HTTPS routing |
| **Service Discovery** | AWS Service Connect | HTTP namespace | Internal Communication | Zero-config DNS |
| **Networking** | Amazon VPC | - | Network Isolation | Multi-AZ deployment |
| **Monitoring** | CloudWatch + Container Insights | - | Observability | 14-day log retention |
| **Infrastructure** | Terraform | >= 1.0 | Infrastructure as Code | Modular design |
| **CI/CD** | Jenkins | LTS | Build & Deploy | ECR integration |

### 🔧 Development Tools

- **Version Control**: Git
- **Container Runtime**: Docker
- **Image Registry**: Amazon ECR
- **Build Tool**: Jenkins Pipeline
- **Infrastructure**: Terraform Modules
- **Monitoring**: CloudWatch Dashboards

## ☁️ AWS Cloud Services

### 🏗️ Complete Service Inventory

This architecture leverages **23 AWS services** across compute, networking, security, monitoring, and DevOps categories.

#### 💻 **Compute Services**

| Service | Resource Name | Purpose | Configuration | Monthly Cost* |
|---------|---------------|---------|---------------|---------------|
| **Amazon ECS** | `ecs-cluster-dev` | Container orchestration | EC2 launch type, Service Connect | $0 (no additional charges) |
| **Amazon EC2** | `t4g.medium` instances | Compute hosts for containers | ARM64, 2 vCPU, 4GB RAM | $60.48 (On-Demand) |
| **Auto Scaling** | `asg-ecs-dev` | Dynamic scaling | Min:1, Max:2, Target:75% CPU | $0 (no additional charges) |

#### 🌐 **Networking & Content Delivery**

| Service | Resource Name | Purpose | Configuration | Monthly Cost* |
|---------|---------------|---------|---------------|---------------|
| **Amazon VPC** | `ecs-sc-vpc-dev` | Network isolation | 11.20.0.0/16 CIDR | $0 |
| **Application Load Balancer** | `alb-dev` | Load balancing & routing | HTTP/HTTPS, 2 AZ | $22.50 + LCU |
| **Internet Gateway** | `igw-dev` | Internet access | Attached to VPC | $0 |
| **Subnets** | Public/Private subnets | Network segmentation | Multi-AZ deployment | $0 |
| **Route Tables** | Public route table | Traffic routing | IGW routes | $0 |
| **Security Groups** | ALB, Frontend, Rails SGs | Network security | Port-based rules | $0 |

#### 🔗 **Service Discovery & Integration**

| Service | Resource Name | Purpose | Configuration | Monthly Cost* |
|---------|---------------|---------|---------------|---------------|
| **Service Connect** | `ecs-sc-demo` namespace | Service discovery | HTTP namespace, DNS-based | $0 |
| **Service Discovery** | HTTP namespace | Internal DNS | Integrated with Service Connect | $0 |

#### 📊 **Monitoring & Logging**

| Service | Resource Name | Purpose | Configuration | Monthly Cost* |
|---------|---------------|---------|---------------|---------------|
| **CloudWatch Logs** | `/ecs/frontend-dev`, `/ecs/rails-dev` | Application logging | 14-day retention | $2.58 |
| **CloudWatch Metrics** | Custom metrics | Performance monitoring | 50 custom metrics | $15.00 |
| **CloudWatch Dashboards** | `ECS-Dashboard-dev` | Visualization | 6 widgets, real-time | $0 (first 3 free) |
| **CloudWatch Alarms** | CPU, Memory, ALB alarms | Alerting | 6 alarms configured | $0.60 |
| **Container Insights** | ECS cluster level | Enhanced monitoring | Resource utilization | $0.40 |

#### 🔐 **Security & Identity**

| Service | Resource Name | Purpose | Configuration | Monthly Cost* |
|---------|---------------|---------|---------------|---------------|
| **IAM Roles** | ECS Task Execution, EC2 Instance | Access control | Least privilege | $0 |
| **IAM Policies** | Custom policies | Permission boundaries | Service-specific | $0 |

#### 📦 **Storage & Database**

| Service | Resource Name | Purpose | Configuration | Monthly Cost* |
|---------|---------------|---------|---------------|---------------|
| **Amazon EBS** | GP3 volumes | Instance storage | 30GB encrypted volumes | ~$2.40 |
| **Amazon ECR** | Container image registry | Image storage | Private repositories | ~$0.10/GB |

#### 🔄 **DevOps & Deployment**

| Service | Resource Name | Purpose | Configuration | Monthly Cost* |
|---------|---------------|---------|---------------|---------------|
| **AWS Systems Manager** | Parameter Store | Configuration management | ECS AMI parameter | $0 (standard tier) |

### 💰 **Total AWS Services Cost Breakdown**

| Category | Services Count | Monthly Cost (On-Demand)* | Monthly Cost (Spot)* |
|----------|----------------|--------------------------|-----------------------|
| **Compute** | 3 | $60.48 | $18.14 |
| **Networking** | 6 | $22.50 | $22.50 |
| **Monitoring** | 5 | $18.58 | $18.58 |
| **Storage** | 2 | $2.50 | $2.50 |
| **Security** | 2 | $0.00 | $0.00 |
| **DevOps** | 1 | $0.00 | $0.00 |
| **Data Transfer** | - | ~$9.00 | ~$9.00 |
| **Total** | **23 services** | **$112.06** | **$70.72** |

*Estimated costs for us-east-1 region with moderate usage

### 🎯 **Service Optimization Benefits**

✅ **Service Connect**: Eliminates need for separate service mesh or discovery solutions  
✅ **ARM64 Instances**: 20% better price-performance compared to x86  
✅ **Container Insights**: Native monitoring without third-party tools  
✅ **Spot Instances**: Up to 70% cost savings for non-production workloads  
✅ **Multi-AZ**: High availability without complexity  



Resource Type
Resource Name
Purpose
Configuration



VPC
ecs-sc-vpc-demo
Network isolation
10.20.0.0/16


Public Subnets
public-a-demo, public-b-demo
Internet-facing services
10.20.1.0/24, 10.20.2.0/24


Private Subnets
private-a-demo, private-b-demo
Internal services
10.20.11.0/24, 10.20.12.0/24


Internet Gateway
igw-demo
Internet access
Attached to VPC


ECS Resources



Resource
Name
Configuration
Purpose



ECS Cluster
ecs-sc-cluster-demo
EC2 launch type, Container Insights
Container orchestration


Service Connect Namespace
ecs-sc-demo
HTTP namespace
Service discovery


Task Definition
frontend
CPU: 256, Memory: 512MB, Port: 80
Frontend container spec


Task Definition
rails
CPU: 256, Memory: 512MB, Port: 3000
Backend container spec


ECS Service
frontend
Desired count: 2, Service Connect
Frontend service management


ECS Service
rails
Desired count: 2, Service Connect
Backend service management


Compute Resources



Resource
Type
Count
Specification



EC2 Instances
t4g.medium
2-4
ARM64, 2 vCPU, 4GB RAM


Auto Scaling Group
ecs-asg-demo
Min: 1, Max: 3, Desired: 2
Auto scaling configuration


Load Balancer Resources



Component
Configuration
Purpose



Application Load Balancer
alb-demo
Internet-facing, HTTP


Target Group
frontend-tg-demo
Port 80, HTTP health check


Listener
HTTP:80
Default routing


Monitoring Resources



Resource
Purpose
Configuration



CloudWatch Log Groups
/ecs/frontend-demo, /ecs/rails-demo
15-day retention


CloudWatch Dashboard
ECS-Monitoring-demo
Comprehensive metrics


Container Insights
ECS cluster level
Enhanced monitoring


Security Resources



Resource
Purpose
Configuration



IAM Role
ecsTaskExecRole-demo
ECS task execution


IAM Role
ecs-instance-role-demo
EC2 instance permissions


Security Groups
alb-sg, frontend-sg, rails-sg
Network security


## 🔗 Service Connect Architecture

### 🔧 Service Connect Components
Namespace Configuration
resource "aws_service_discovery_http_namespace" "app_ns" {
  name        = var.service_namespace
  description = "Service Connect namespace"
}

ECS Cluster with Service Connect Defaults
resource "aws_ecs_cluster" "this" {
  name = "ecs-sc-cluster-demo"
  
  service_connect_defaults {
    namespace = aws_service_discovery_http_namespace.app_ns.arn
  }
}

Service Connect Configuration for Services
# Frontend Service Connect
service_connect_configuration {
  enabled   = true
  namespace = aws_service_discovery_http_namespace.app_ns.name

  service {
    port_name = "nginx"
    client_alias {
      port     = 80
      dns_name = "frontend"
    }
  }
}

# Rails Service Connect
service_connect_configuration {
  enabled   = true
  namespace = aws_service_discovery_http_namespace.app_ns.name

  service {
    port_name = "rails"
    client_alias {
      port     = 3000
      dns_name = "rails"
    }
  }
}

Service Connect Benefits

Automatic Service Discovery:
Services can communicate using simple DNS names
No need for hardcoded IP addresses or manual configuration
Built-in load balancing across service tasks


Traffic Management:
Automatic health checking and failover
Traffic encryption (optional)
Connection draining during deployments


Monitoring Integration:
Built-in CloudWatch metrics for service-to-service communication
Traffic flow monitoring
Error rate tracking



## 🔄 Jenkins CI/CD Pipeline

### 🏗️ Complete Deployment Pipeline

```mermaid
flowchart TD
    Developer["👨‍💻 Developer"] -->|"git push"| GitRepo["📂 Git Repository"]
    GitRepo -->|"webhook"| Jenkins["🏗️ Jenkins"]
    
    subgraph Jenkins["🏗️ Jenkins Pipeline"]
        Checkout["📥 Checkout Code"]
        Build["🔨 Build Docker Images"]
        Test["🧪 Run Tests"]
        Push["📤 Push to ECR"]
        Deploy["🚀 Deploy to ECS"]
        
        Checkout --> Build
        Build --> Test
        Test --> Push
        Push --> Deploy
    end
    
    Push -->|"docker push"| ECR["📦 Amazon ECR"]
    Deploy -->|"update service"| ECS["📦 Amazon ECS"]
    
    subgraph AWS["☁️ AWS Infrastructure"]
        ECR
        ECS
        CW["📊 CloudWatch"]
    end
    
    ECS -.-> CW
    Jenkins -.->|"monitoring"| CW
```

### 📋 Pipeline Stages

#### **Stage 1: Source Code Management**
```groovy
stage('Checkout') {
    steps {
        checkout scm
        sh 'git rev-parse --short HEAD > commit_id.txt'
        script {
            env.COMMIT_ID = readFile('commit_id.txt').trim()
        }
    }
}
```

#### **Stage 2: Build Docker Images**
```groovy
stage('Build Images') {
    parallel {
        stage('Build Frontend') {
            steps {
                sh '''
                    docker build -t frontend:${COMMIT_ID} ./frontend
                    docker tag frontend:${COMMIT_ID} ${ECR_FRONTEND_URI}:${COMMIT_ID}
                    docker tag frontend:${COMMIT_ID} ${ECR_FRONTEND_URI}:latest
                '''
            }
        }
        stage('Build Backend') {
            steps {
                sh '''
                    docker build -t rails:${COMMIT_ID} ./backend
                    docker tag rails:${COMMIT_ID} ${ECR_BACKEND_URI}:${COMMIT_ID}
                    docker tag rails:${COMMIT_ID} ${ECR_BACKEND_URI}:latest
                '''
            }
        }
    }
}
```

#### **Stage 3: Testing**
```groovy
stage('Run Tests') {
    parallel {
        stage('Frontend Tests') {
            steps {
                sh 'docker run --rm frontend:${COMMIT_ID} npm test'
            }
        }
        stage('Backend Tests') {
            steps {
                sh 'docker run --rm rails:${COMMIT_ID} bundle exec rspec'
            }
        }
    }
}
```

#### **Stage 4: Push to ECR**
```groovy
stage('Push to ECR') {
    steps {
        script {
            sh '''
                aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin ${ECR_REGISTRY}
                docker push ${ECR_FRONTEND_URI}:${COMMIT_ID}
                docker push ${ECR_FRONTEND_URI}:latest
                docker push ${ECR_BACKEND_URI}:${COMMIT_ID}
                docker push ${ECR_BACKEND_URI}:latest
            '''
        }
    }
}
```

#### **Stage 5: Deploy to ECS**
```groovy
stage('Deploy to ECS') {
    steps {
        script {
            sh '''
                # Update task definitions with new image URIs
                aws ecs update-service --cluster ecs-cluster-${ENVIRONMENT} \
                    --service frontend-${ENVIRONMENT} --force-new-deployment
                    
                aws ecs update-service --cluster ecs-cluster-${ENVIRONMENT} \
                    --service rails-${ENVIRONMENT} --force-new-deployment
                    
                # Wait for deployment to complete
                aws ecs wait services-stable --cluster ecs-cluster-${ENVIRONMENT} \
                    --services frontend-${ENVIRONMENT} rails-${ENVIRONMENT}
            '''
        }
    }
}
```

### 🔧 Jenkins Configuration

#### **Required Plugins**
- Docker Pipeline
- AWS Steps
- Pipeline: Stage View
- Blue Ocean (optional)
- CloudWatch Logs

#### **Environment Variables**
```bash
# ECR Configuration
ECR_REGISTRY=028892270743.dkr.ecr.us-east-1.amazonaws.com
ECR_FRONTEND_URI=${ECR_REGISTRY}/ecs-frontend
ECR_BACKEND_URI=${ECR_REGISTRY}/ecs-backend

# ECS Configuration
ECS_CLUSTER=ecs-cluster-dev
ENVIRONMENT=dev
AWS_REGION=us-east-1

# Application Configuration
APP_VERSION=${BUILD_NUMBER}
COMMIT_ID=${GIT_COMMIT}
```

#### **IAM Permissions for Jenkins**
```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "ecr:GetAuthorizationToken",
                "ecr:BatchCheckLayerAvailability",
                "ecr:GetDownloadUrlForLayer",
                "ecr:BatchGetImage",
                "ecr:PutImage",
                "ecr:InitiateLayerUpload",
                "ecr:UploadLayerPart",
                "ecr:CompleteLayerUpload"
            ],
            "Resource": "*"
        },
        {
            "Effect": "Allow",
            "Action": [
                "ecs:UpdateService",
                "ecs:DescribeServices",
                "ecs:DescribeTaskDefinition",
                "ecs:RegisterTaskDefinition"
            ],
            "Resource": "*"
        }
    ]
}
```

### 🎯 Pipeline Benefits

✅ **Zero-Downtime Deployments**: Rolling updates with health checks  
✅ **Automated Testing**: Parallel test execution for faster feedback  
✅ **Image Versioning**: Git commit-based tagging strategy  
✅ **Rollback Capability**: Previous images remain available in ECR  
✅ **Environment Consistency**: Same pipeline for dev/staging/prod  
✅ **Security**: IAM roles with least privilege access  

## 📊 CloudWatch Monitoring & Cost Analysis

### 📈 Monitoring Dashboard Overview

Our CloudWatch implementation provides **comprehensive observability** across all architecture components:

```mermaid
graph TB
    subgraph CloudWatch["📊 CloudWatch Monitoring"]
        Dashboard["📊 Dashboard<br/>ECS-Dashboard-dev"]
        Logs["📄 Log Groups<br/>/ecs/frontend-dev<br/>/ecs/rails-dev"]
        Metrics["📈 Metrics<br/>Custom + Container Insights"]
        Alarms["🚨 Alarms<br/>CPU, Memory, ALB"]
    end
    
    subgraph Sources["📝 Data Sources"]
        ECS_Services["📦 ECS Services"]
        ALB["⚖️ Application Load Balancer"]
        EC2["💻 EC2 Instances"]
        ServiceConnect["🔗 Service Connect"]
    end
    
    ECS_Services --> Logs
    ECS_Services --> Metrics
    ALB --> Metrics
    EC2 --> Metrics
    ServiceConnect --> Metrics
    
    Metrics --> Dashboard
    Metrics --> Alarms
    Logs --> Dashboard
```

### 🛠️ CloudWatch Configuration

#### **Log Groups (14-day retention)**
```terraform
resource "aws_cloudwatch_log_group" "ecs_services" {
  for_each = toset(["frontend", "rails"])

  name              = "/ecs/${each.key}-${var.tags.Environment}"
  retention_in_days = 14
  kms_key_id        = null

  tags = merge(var.tags, {
    Service = each.key
    Type    = "ecs-service"
  })
}
```

#### **Container Insights Enabled**
```terraform
resource "aws_ecs_cluster" "this" {
  name = "ecs-cluster-${var.tags.Environment}"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}
```

#### **Comprehensive Dashboard**
The dashboard includes **6 widget types**:
- ⚙️ ECS Service Metrics (CPU/Memory)
- ⚖️ ALB Performance & Response Codes
- 🎥 Container Insights Resource Usage
- ❤️ Healthy/Unhealthy Host Counts
- 📄 Real-time Log Streams
- 📈 Running/Pending Task Counts

#### **Intelligent Alerting**
```terraform
# CPU Utilization Alarms
resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  for_each = toset(["frontend", "rails"])
  
  alarm_name          = "ecs-${each.key}-high-cpu-${var.tags.Environment}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "CPUUtilization"
  threshold           = "80"
  # Triggers after 10 minutes of 80%+ CPU
}

# Memory Utilization Alarms  
resource "aws_cloudwatch_metric_alarm" "high_memory" {
  for_each = toset(["frontend", "rails"])
  
  alarm_name          = "ecs-${each.key}-high-memory-${var.tags.Environment}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "2"
  metric_name         = "MemoryUtilization"
  threshold           = "80"
}

# ALB 5XX Error Alarms
resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  alarm_name          = "alb-high-5xx-${var.tags.Environment}"
  metric_name         = "HTTPCode_Target_5XX_Count"
  threshold           = "10"
  # Triggers after 10 5XX errors in 10 minutes
}
```

### 💰 Comprehensive CloudWatch Cost Analysis

#### **Current Configuration Analysis**

| Component | Configuration | Data Volume | Monthly Cost | Annual Cost |
|-----------|---------------|-------------|--------------|-------------|
| **Log Groups** | 2 groups, 14-day retention | 5GB ingestion | $2.58 | $30.96 |
| **Custom Metrics** | 50 metrics across services | Standard resolution | $15.00 | $180.00 |
| **Container Insights** | 4 containers (2 services × 2 tasks) | Enhanced monitoring | $0.40 | $4.80 |
| **CloudWatch Alarms** | 6 alarms (CPU, Memory, ALB) | Standard alarms | $0.60 | $7.20 |
| **Dashboard** | 1 dashboard with 6 widgets | Interactive widgets | $0.00 | $0.00 |
| **Data Transfer** | Logs + metrics egress | 100MB/month | $0.09 | $1.08 |
| **Total CloudWatch** | - | - | **$18.67** | **$224.04** |

#### **📈 Cost Breakdown by Feature**

```mermaid
pie title CloudWatch Monthly Cost Distribution ($18.67)
    "Custom Metrics" : 80.4
    "Log Ingestion" : 13.8
    "Alarms" : 3.2
    "Container Insights" : 2.1
    "Data Transfer" : 0.5
```

#### **📊 Log Ingestion Analysis**

| Log Source | Daily Volume | Monthly Volume | Retention | Cost |
|------------|--------------|----------------|-----------|------|
| **Frontend Logs** | 80MB | 2.4GB | 14 days | $1.29 |
| **Rails API Logs** | 85MB | 2.6GB | 14 days | $1.33 |
| **Total Logs** | 165MB | 5GB | 14 days | **$2.62** |

**Cost Calculation:**
- Ingestion: 5GB × $0.50/GB = $2.50
- Storage: 2.5GB average × $0.03/GB = $0.075  
- Total: $2.58/month

#### **📉 Metrics Analysis**

| Metric Category | Count | Resolution | Monthly Cost |
|-----------------|-------|------------|-------------|
| **ECS Service Metrics** | 16 metrics | 5-minute | $4.80 |
| **ALB Metrics** | 12 metrics | 1-minute | $3.60 |
| **Container Insights** | 20 metrics | 5-minute | $6.00 |
| **Custom Application Metrics** | 2 metrics | 1-minute | $0.60 |
| **Total Metrics** | **50 metrics** | Mixed | **$15.00** |

**Metric Details:**
- Standard metrics: 45 × $0.30 = $13.50
- High-resolution metrics: 5 × $0.30 = $1.50
- Container Insights: 4 containers × $0.10 = $0.40

#### **🚀 Cost Optimization Strategies**

##### **Immediate Optimizations (Save $8.50/month)**

| Optimization | Current Cost | Optimized Cost | Savings |
|--------------|--------------|----------------|----------|
| **Reduce log retention** (14→7 days) | $2.58 | $1.35 | $1.23 |
| **Filter noisy logs** (reduce 30%) | $2.58 | $1.81 | $0.77 |
| **Optimize metrics frequency** | $15.00 | $9.00 | $6.00 |
| **Alarm consolidation** | $0.60 | $0.30 | $0.30 |
| **Remove redundant metrics** | $15.00 | $12.00 | $3.00** |

*Note: Some optimizations overlap

##### **Advanced Optimizations**

1. **Log Sampling for Non-Production**
   ```terraform
   # Sample 10% of debug logs
   sampling_rate = var.environment == "prod" ? 1.0 : 0.1
   ```
   **Savings: $1.80/month**

2. **Metric Aggregation**
   ```terraform
   # Use composite alarms instead of individual service alarms
   resource "aws_cloudwatch_composite_alarm" "service_health" {
     alarm_name = "overall-service-health"
     # Combines multiple metrics
   }
   ```
   **Savings: $2.40/month**

3. **Smart Retention Policies**
   ```terraform
   retention_in_days = var.environment == "prod" ? 30 : 7
   ```
   **Savings: $1.23/month**

#### **🎯 Environment-Based Cost Comparison**

| Environment | Log Retention | Metrics | Alarms | Monthly Cost |
|-------------|---------------|---------|---------|-------------|
| **Production** | 30 days | All metrics | All alarms | $28.50 |
| **Staging** | 14 days | Essential metrics | Key alarms | $18.67 |
| **Development** | 7 days | Basic metrics | Critical alarms | $12.30 |

### 📊 Complete Infrastructure Cost Analysis
Compute Resources



Resource
Configuration
Monthly Cost (USD)



EC2 Instances
2x t4g.medium (On-Demand)
$60.48


EC2 Instances
2x t4g.medium (Spot)
~$18.14


Application Load Balancer
1x ALB + LCU usage
~$22.50


ECS Service
No additional charge
$0.00


Networking



Resource
Configuration
Monthly Cost (USD)



NAT Gateway
Not used
$0.00


Data Transfer
100GB out
~$9.00


VPC
Default pricing
$0.00


Monitoring & Logging



Resource
Configuration
Monthly Cost (USD)



CloudWatch Logs
5GB ingestion + 15-day storage
~$3.50


CloudWatch Metrics
50 custom metrics
~$15.00


Container Insights
4 containers
$0.40


CloudWatch Alarms
6 alarms
$0.60


CloudWatch Dashboard
1 dashboard
$0.00


Service Connect



Resource
Configuration
Monthly Cost (USD)



Service Connect
No additional charge
$0.00


Total Estimated Monthly Costs
Scenario 1: On-Demand Instances
Compute: $60.48
Load Balancer: $22.50
Data Transfer: $9.00
CloudWatch Monitoring: $19.50
────────────────────────────
Total: $111.48 per month

Scenario 2: Spot Instances (Recommended for Dev/Test)
Compute: $18.14
Load Balancer: $22.50
Data Transfer: $9.00
CloudWatch Monitoring: $19.50
────────────────────────────
Total: $69.14 per month

CloudWatch Cost Breakdown Details
Logs Cost Calculation

Ingestion: 5GB × $0.50/GB = $2.50
Storage: 2.5GB × $0.03/GB = $0.08
Total Logs: ~$2.58 per month

Metrics Cost Calculation

Custom Metrics: 50 metrics × $0.30 = $15.00
Container Insights: 4 containers × $0.10 = $0.40
Alarms: 6 alarms × $0.10 = $0.60
Total Metrics: ~$16.00 per month

Cost Optimization Recommendations
Immediate Savings

Use Spot Instances: Save ~70% on compute costs
Right-size Instances: Monitor usage and adjust instance sizes
Optimize Log Retention: Adjust from 15 to 7 days for dev environments

Advanced Optimizations

Auto-scaling: Scale instances based on demand
Reserved Instances: For production workloads (1-year savings: ~40%)
Log Filtering: Reduce unnecessary log ingestion
Metric Aggregation: Reduce custom metric dimensions

Service Connect Cost Benefits

Cost Savings Compared to Alternatives:
vs ELB per service: Save ~$18/month per internal service
vs Route53 Discovery: Simplified management, no additional cost
vs Third-party Solutions: No additional licensing costs


Operational Benefits:
Reduced configuration complexity
Built-in health checking
Integrated with CloudWatch monitoring



## 📈 Deployment Flow Diagrams

### 🚀 Complete Infrastructure Deployment Flow

```mermaid
flowchart TD
    Start(["Start Deployment"]) --> TerraformInit["terraform init"]
    TerraformInit --> TerraformPlan["terraform plan"]
    TerraformPlan --> ReviewPlan{"Review Plan?"}
    
    ReviewPlan -->|"Approve"| TerraformApply["terraform apply"]
    ReviewPlan -->|"Reject"| ModifyCode["Modify Code"]
    ModifyCode --> TerraformPlan
    
    subgraph Infrastructure["Infrastructure Provisioning"]
        TerraformApply --> VPC["🏠 Create VPC<br/>Subnets, IGW, Routes"]
        VPC --> IAM["🔐 Create IAM Roles<br/>ECS, EC2 Policies"]
        IAM --> ECS_Cluster["📦 Create ECS Cluster<br/>Service Connect Namespace"]
        ECS_Cluster --> ALB["⚖️ Create ALB<br/>Target Groups, Listeners"]
        ALB --> ASG["📈 Create Auto Scaling<br/>Launch Template, ASG"]
        ASG --> Monitoring["📊 Create CloudWatch<br/>Logs, Dashboard, Alarms"]
    end
    
    Monitoring --> Services["📋 Deploy ECS Services"]
    
    subgraph ServiceDeployment["Service Deployment"]
        Services --> FrontendTask["🎨 Frontend Task Definition"]
        Services --> RailsTask["⚙️ Rails Task Definition"]
        FrontendTask --> FrontendService["🎨 Frontend ECS Service"]
        RailsTask --> RailsService["⚙️ Rails ECS Service"]
        FrontendService --> ServiceConnect["🔗 Configure Service Connect"]
        RailsService --> ServiceConnect
    end
    
    ServiceConnect --> HealthCheck{"Health Checks Pass?"}
    HealthCheck -->|"Yes"| Success(["✅ Deployment Complete"])
    HealthCheck -->|"No"| Debug["🔍 Debug Issues"]
    Debug --> Rollback{"Rollback?"}
    Rollback -->|"Yes"| TerraformDestroy["terraform destroy"]
    Rollback -->|"No"| FixIssues["🛠️ Fix Configuration"]
    FixIssues --> TerraformPlan
    TerraformDestroy --> Start
```

### 🔄 CI/CD Integration Flow

```mermaid
flowchart LR
    subgraph Developer["👨‍💻 Developer Workflow"]
        DevStart(["Start Development"]) --> CodeChange["📝 Code Changes"]
        CodeChange --> LocalTest["🧪 Local Testing"]
        LocalTest --> GitCommit["📤 Git Commit"]
    end
    
    GitCommit --> GitWebhook["🔗 Git Webhook"]
    
    subgraph Jenkins["🏗️ Jenkins Pipeline"]
        GitWebhook --> JenkinsStage1["📥 Checkout"]
        JenkinsStage1 --> JenkinsStage2["🔨 Build Images"]
        JenkinsStage2 --> JenkinsStage3["🧪 Run Tests"]
        JenkinsStage3 --> TestResult{"Tests Pass?"}
        TestResult -->|"No"| TestFail["❌ Notify Developer"]
        TestResult -->|"Yes"| JenkinsStage4["📤 Push to ECR"]
        JenkinsStage4 --> JenkinsStage5["🚀 Deploy to ECS"]
    end
    
    TestFail --> DevStart
    
    subgraph AWS["☁️ AWS Infrastructure"]
        JenkinsStage4 --> ECR["📦 Amazon ECR"]
        JenkinsStage5 --> ECS["📦 Amazon ECS"]
        ECS --> ServiceConnect["🔗 Service Connect"]
        ServiceConnect --> LoadBalancer["⚖️ Load Balancer"]
        LoadBalancer --> Users["👥 End Users"]
    end
    
    subgraph Monitoring["📊 Monitoring & Alerting"]
        ECS --> CloudWatch["📊 CloudWatch"]
        CloudWatch --> Alerts["🚨 Alerts"]
        Alerts --> DevOpsTeam["👨‍💻 DevOps Team"]
    end
```

### 🔍 Service Connect Discovery Flow

```mermaid
sequenceDiagram
    participant F as 🎨 Frontend Container
    participant SC as 🔗 Service Connect Agent
    participant NS as 📋 Service Connect Namespace
    participant R1 as ⚙️ Rails Container 1
    participant R2 as ⚙️ Rails Container 2
    participant CW as 📊 CloudWatch
    
    Note over F,CW: Service Discovery & Load Balancing
    
    F->>SC: DNS Query: rails.ecs-sc-demo
    SC->>NS: Resolve service name
    NS->>SC: Return available endpoints
    SC->>SC: Health check endpoints
    SC->>SC: Apply load balancing
    
    alt Endpoint 1 is healthy
        SC->>R1: Route request to Rails 1
        R1->>SC: Response
    else Endpoint 1 is unhealthy
        SC->>R2: Route request to Rails 2
        R2->>SC: Response
    end
    
    SC->>F: Return response
    SC->>CW: Send metrics & logs
    
    Note over F,CW: Automatic failover and monitoring
```

### 🏗️ Module Dependencies

```mermaid
graph TD
    subgraph TerraformModules["📁 Terraform Module Structure"]
        Main["main.tf<br/>🎯 Root Module"]
        
        subgraph CoreModules["Core Infrastructure"]
            VPC_Mod["🏠 VPC Module<br/>vpc/"]
            IAM_Mod["🔐 IAM Module<br/>iam/"]
        end
        
        subgraph ComputeModules["Compute & Container"]
            ECS_Mod["📦 ECS Cluster<br/>ecs-cluster/"]
            ASG_Mod["📈 Auto Scaling<br/>asg/"]
            Services_Mod["📋 ECS Services<br/>ecs-services/"]
        end
        
        subgraph NetworkModules["Networking"]
            ALB_Mod["⚖️ Load Balancer<br/>alb/"]
        end
        
        subgraph MonitoringModules["Observability"]
            CW_Mod["📊 CloudWatch<br/>monitoring/"]
        end
    end
    
    Main --> VPC_Mod
    Main --> IAM_Mod
    Main --> ECS_Mod
    Main --> ASG_Mod
    Main --> ALB_Mod
    Main --> CW_Mod
    Main --> Services_Mod
    
    VPC_Mod --> ALB_Mod
    VPC_Mod --> ASG_Mod
    VPC_Mod --> Services_Mod
    IAM_Mod --> ECS_Mod
    IAM_Mod --> ASG_Mod
    IAM_Mod --> Services_Mod
    ECS_Mod --> Services_Mod
    ALB_Mod --> Services_Mod
    
    classDef coreModule fill:#FF9900,stroke:#FF9900,stroke-width:2px,color:#fff
    classDef computeModule fill:#F58536,stroke:#F58536,stroke-width:2px,color:#fff
    classDef networkModule fill:#4B8BBE,stroke:#4B8BBE,stroke-width:2px,color:#fff
    classDef monitoringModule fill:#6AAD3D,stroke:#6AAD3D,stroke-width:2px,color:#fff
    
    class VPC_Mod,IAM_Mod coreModule
    class ECS_Mod,ASG_Mod,Services_Mod computeModule
    class ALB_Mod networkModule
    class CW_Mod monitoringModule
```

## 🚀 Implementation Guide

### 📁 Terraform Module Structure

Key Service Connect Configuration
Service Discovery Setup
# Service Connect Namespace
resource "aws_service_discovery_http_namespace" "app_ns" {
  name        = var.service_namespace
  description = "Service Connect namespace for ECS services"
}

# ECS Cluster with Service Connect defaults
resource "aws_ecs_cluster" "this" {
  name = "ecs-sc-cluster-demo"

  service_connect_defaults {
    namespace = aws_service_discovery_http_namespace.app_ns.arn
  }

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}

Service Configuration with Service Connect
resource "aws_ecs_service" "frontend" {
  # ... other configuration ...

  service_connect_configuration {
    enabled   = true
    namespace = aws_service_discovery_http_namespace.app_ns.name

    service {
      port_name      = "nginx"
      discovery_name = "frontend"
      
      client_alias {
        port     = 80
        dns_name = "frontend"
      }
    }
  }
}

Monitoring Configuration
Container Insights Enablement
resource "aws_ecs_cluster" "this" {
  name = "ecs-sc-cluster-demo"

  configuration {
    execute_command_configuration {
      logging = "DEFAULT"
    }
  }

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}

CloudWatch Log Groups
resource "aws_cloudwatch_log_group" "ecs_services" {
  for_each = toset(["frontend", "rails"])

  name              = "/ecs/${each.key}-demo"
  retention_in_days = 15
  kms_key_id        = null

  tags = merge(var.tags, {
    Service = each.key
    Type    = "ecs-service"
  })
}

Deployment Flow
Complete Deployment Process

Terraform Apply
Create VPC Resources
Create IAM Roles
Create ECS Cluster
Create Service Connect Namespace
Create ALB
Create Auto Scaling Group
Create CloudWatch Resources
Deploy ECS Services
Configure Service Connect
Verify Deployment
Update CloudWatch Dashboard

Deployment Commands
# Initialize Terraform
terraform init

# Plan deployment
terraform plan -var-file=terraform.tfvars

# Apply configuration
terraform apply -var-file=terraform.tfvars -auto-approve

# Verify deployment
terraform output alb_dns_name

Verification Steps
Service Connect Verification
# Get task IP addresses
aws ecs list-tasks --cluster ecs-sc-cluster-demo --service frontend
aws ecs describe-tasks --cluster ecs-sc-cluster-demo --tasks [task-arn]

# Test Service Connect DNS resolution
docker exec [frontend-container] nslookup rails.ecs-sc-demo

# Test internal connectivity
docker exec [frontend-container] curl -v http://rails:3000/health

CloudWatch Verification
# Check CloudWatch logs
aws logs describe-log-groups --log-group-name-prefix "/ecs/"

# Check Container Insights metrics
aws cloudwatch get-metric-statistics \
    --namespace AWS/ECS \
    --metric-name CPUUtilization \
    --dimensions Name=ClusterName,Value=ecs-sc-cluster-demo \
    --start-time 2024-01-01T00:00:00Z \
    --end-time 2024-01-02T00:00:00Z \
    --period 300 \
    --statistics Average

Troubleshooting
Common Service Connect Issues



Issue
Symptoms
Solution



DNS Resolution Failure
Frontend cannot resolve "rails"
Verify Service Connect configuration


Connection Timeout
Requests to backend timeout
Check security groups and service health


Service Discovery Issues
Services not appearing in namespace
Verify IAM permissions and namespace ARN


CloudWatch Monitoring Issues



Issue
Symptoms
Solution



No Logs in CloudWatch
Log groups empty
Check IAM permissions for ECS task role


Missing Metrics
Container Insights not showing data
Verify Container Insights is enabled


High Costs
Unexpected CloudWatch charges
Review log retention and metric dimensions


Debug Commands
Service Connect Debugging
# Check Service Connect configuration
aws ecs describe-services --cluster ecs-sc-cluster-demo --services frontend rails

# Verify namespace
aws servicediscovery list-namespaces

# Check service discovery
aws servicediscovery list-services --namespace-id [namespace-id]

CloudWatch Debugging
# Check log streams
aws logs describe-log-streams --log-group-name /ecs/frontend-demo

# Get specific log events
aws logs get-log-events \
    --log-group-name /ecs/frontend-demo \
    --log-stream-name [stream-name]

# Check metric data
aws cloudwatch list-metrics --namespace AWS/ECS

Production Recommendations
Service Connect Best Practices

Use Descriptive Names: Choose clear service names for DNS resolution
Implement Health Checks: Configure proper health check endpoints
Monitor Traffic: Use CloudWatch to monitor service-to-service communication
Plan for Failover: Design services to handle temporary unavailability

CloudWatch Optimization

Log Retention Policy: Adjust retention based on compliance needs
Metric Filters: Create filters to reduce unnecessary log storage
Alarm Optimization: Set meaningful thresholds to avoid noise
Cost Monitoring: Use AWS Budgets to monitor CloudWatch costs

Cost Optimization

Use Spot Instances: For development and test environments
Right-size Resources: Monitor usage and adjust instance sizes
Implement Auto-scaling: Scale based on actual demand
Review Log Volumes: Regularly audit log ingestion volumes

This documentation provides a comprehensive guide for deploying ECS with Service Connect and CloudWatch monitoring, including detailed cost analysis and troubleshooting guidance. The architecture is production-ready and follows AWS best practices for containerized applications.