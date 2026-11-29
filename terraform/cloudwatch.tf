# ECS Application Log Group

resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/shipyard-dev-app"
  retention_in_days = 7
  kms_key_id        = aws_kms_key.logs.arn

  tags = {
    Name = "shipyard-dev-ecs-logs"
  }
}


# Client VPN Log Group

resource "aws_cloudwatch_log_group" "vpn" {
  name              = "/vpn/shipyard-dev"
  retention_in_days = 7
  kms_key_id        = aws_kms_key.logs.arn

  tags = {
    Name = "shipyard-dev-vpn-logs"
  }
}


resource "aws_cloudwatch_log_stream" "vpn" {
  name           = "connection"
  log_group_name = aws_cloudwatch_log_group.vpn.name
}

# ECS CPU Utilization Alarm

resource "aws_cloudwatch_metric_alarm" "ecs_cpu" {
  alarm_name          = "shipyard-dev-ecs-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 3
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ECS"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "notBreaching"

  dimensions = {
    ClusterName = aws_ecs_cluster.main.name
    ServiceName = aws_ecs_service.app.name
  }

  alarm_description = "ECS CPU utilization exceeds 80 percent"
}

# ECS Memory Utilization Alarm

resource "aws_cloudwatch_metric_alarm" "ecs_memory" {
  alarm_name          = "shipyard-dev-ecs-high-memory"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 3
  metric_name         = "MemoryUtilization"
  namespace           = "AWS/ECS"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "notBreaching"

  dimensions = {
    ClusterName = aws_ecs_cluster.main.name
    ServiceName = aws_ecs_service.app.name
  }

  alarm_description = "ECS memory utilization exceeds 80 percent"
}

# RDS CPU Utilization Alarm

resource "aws_cloudwatch_metric_alarm" "rds_cpu" {
  alarm_name          = "shipyard-dev-rds-high-cpu"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 3
  metric_name         = "CPUUtilization"
  namespace           = "AWS/RDS"
  period              = 60
  statistic           = "Average"
  threshold           = 80
  treat_missing_data  = "missing"

  dimensions = {
    DBInstanceIdentifier = aws_db_instance.main.identifier
  }

  alarm_description = "RDS CPU utilization exceeds 80 percent"
}

# RDS Freeable Memory Alarm

resource "aws_cloudwatch_metric_alarm" "rds_memory" {
  alarm_name          = "shipyard-dev-rds-low-memory"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 3
  metric_name         = "FreeableMemory"
  namespace           = "AWS/RDS"
  period              = 60
  statistic           = "Average"
  threshold           = 256 * 1024 * 1024
  treat_missing_data  = "missing"

  dimensions = {
    DBInstanceIdentifier = aws_db_instance.main.identifier
  }

  alarm_description = "RDS available memory below 256 MiB"
}

# RDS Free Storage Space Alarm

resource "aws_cloudwatch_metric_alarm" "rds_storage" {
  alarm_name          = "shipyard-dev-rds-low-storage"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 3
  metric_name         = "FreeStorageSpace"
  namespace           = "AWS/RDS"
  period              = 60
  statistic           = "Average"
  threshold           = 5 * 1024 * 1024 * 1024
  treat_missing_data  = "missing"

  dimensions = {
    DBInstanceIdentifier = aws_db_instance.main.identifier
  }

  alarm_description = "RDS free storage below 5 GiB"
}


# ALB Healthy Host Count Alarm

resource "aws_cloudwatch_metric_alarm" "alb_healthy_host" {
  alarm_name          = "shipyard-dev-alb-low-healthy-hosts"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 2
  metric_name         = "HealthyHostCount"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Minimum"
  threshold           = 1
  treat_missing_data  = "missing"

  dimensions = {
    LoadBalancer = aws_lb.main.arn_suffix
    TargetGroup  = aws_lb_target_group.app.arn_suffix
  }

  alarm_description = "No healthy targets available"
}


# ALB 5XX Error Alarm

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  alarm_name          = "shipyard-dev-alb-5xx-errors"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = "HTTPCode_ELB_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  statistic           = "Sum"
  threshold           = 5
  treat_missing_data  = "notBreaching"

  dimensions = {
    LoadBalancer = aws_lb.main.arn_suffix
  }

  alarm_description = "ALB generates 5 or more 5XX errors per minute"
}


# ALB Target Response Time Alarm

resource "aws_cloudwatch_metric_alarm" "alb_response_time" {
  alarm_name          = "shipyard-dev-alb-high-response-time"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 3
  metric_name         = "TargetResponseTime"
  namespace           = "AWS/ApplicationELB"
  period              = 60
  extended_statistic  = "p95"
  threshold           = 2
  treat_missing_data  = "notBreaching"

  dimensions = {
    LoadBalancer = aws_lb.main.arn_suffix
    TargetGroup  = aws_lb_target_group.app.arn_suffix
  }

  alarm_description = "Average target response time exceeds 2 seconds"
}

