
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-northeast-3"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/20"
}

variable "vpn_certificate_arn" {
  description = "ACM certificate ARN for Client VPN"
  type        = string
}


variable "alb_certificate_arn" {
  description = "ACM certificate ARN for Internal ALB"
  type        = string
}


variable "app_image_tag" {
  description = "Application container image tag"
  type        = string
  default     = "v2"
}


variable "app_min_tasks" {
  description = "Minimum number of ECS tasks"
  type        = number
  default     = 0
}


variable "app_max_tasks" {
  description = "Maximum number of ECS tasks"
  type        = number
  default     = 2
}
