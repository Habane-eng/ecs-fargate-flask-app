variable "aws_region" {
  description = "AWS region for the ECS project"
  type        = string
  default     = "ca-central-1"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "ecs-fargate-flask-app"
}

variable "domain_name" {
  description = "Root domain name"
  type        = string
  default     = "haabne.com"
}

variable "app_subdomain" {
  description = "Application subdomain"
  type        = string
  default     = "tm"
}

variable "container_port" {
  description = "Container port"
  type        = number
  default     = 5000
}