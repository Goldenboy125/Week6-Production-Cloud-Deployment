# Alarm 1: High CPU utilisation
resource "aws_cloudwatch_metric_alarm" "high_cpu" {
  alarm_name          = "Week6-High-CPU"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 80
  alarm_description   = "EC2 CPU utilisation is above 80%."

  dimensions = {
    InstanceId = aws_instance.web.id
  }

  treat_missing_data = "notBreaching"
}

# Alarm 2: EC2 instance status check failure
resource "aws_cloudwatch_metric_alarm" "status_check" {
  alarm_name          = "Week6-EC2-Status-Check-Failure"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "StatusCheckFailed"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Maximum"
  threshold           = 0
  alarm_description   = "EC2 instance status check has failed."

  dimensions = {
    InstanceId = aws_instance.web.id
  }

  treat_missing_data = "notBreaching"
}

# Alarm 3: High incoming network traffic
resource "aws_cloudwatch_metric_alarm" "high_network_in" {
  alarm_name          = "Week6-High-Network-In"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "NetworkIn"
  namespace           = "AWS/EC2"
  period              = 300
  statistic           = "Average"
  threshold           = 10000000
  alarm_description   = "Average incoming network traffic exceeds 10 MB per period."

  dimensions = {
    InstanceId = aws_instance.web.id
  }

  treat_missing_data = "notBreaching"
}
