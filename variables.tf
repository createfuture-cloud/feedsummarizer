variable "environment" {
  type        = string
  default     = "prod"
  description = "Environment name to suffix to resources"
}

variable "log_level" {
  type        = string
  default     = "INFO"
  description = "Lambda Log Level"
}

variable "bedrock_model" {
  default     = "eu.anthropic.claude-sonnet-5-5"
  type        = string
  description = "Which bedrock model ID to use"
}

variable "schedule_expression" {
  type        = string
  description = "AWS EventBridge Scheduler Expression for when to run"
  default     = "cron(30 8 ? * FRI *)"
}

variable "schedule_expression_timezone" {
  type        = string
  description = "Timezone for the schedule expression"
  default     = "UTC"
}

variable "architecture" {
  type        = string
  description = "CPU Architecture to Build & Deploy"
  default     = "x86_64"
}

variable "log_retention_days" {
  description = "How many days to keep the Lambda's CloudWatch logs"
  type        = number
  default     = 90
}

variable "alarm_actions" {
  description = "ARNs (e.g. SNS topics) to notify when the function errors"
  type        = list(string)
  default     = []
}
