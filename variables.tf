variable "api_id" {
  description = "The identifier of the API this stage belongs to."
  type        = string
}

variable "stage_name" {
  description = "The name of the stage. Use $default for the default stage of an HTTP API."
  type        = string
  default     = "$default"
}

variable "auto_deploy" {
  description = "Whether updates to an API automatically trigger a new deployment."
  type        = bool
  default     = true
}

variable "default_route_settings" {
  description = "Default route settings (throttling) for the stage. Set to null to omit."
  type = object({
    throttling_burst_limit = optional(number)
    throttling_rate_limit  = optional(number)
  })
  default = null
}

variable "access_log_destination_arn" {
  description = "CloudWatch Logs log group ARN for access logs. Set to null to disable access logging."
  type        = string
  default     = null
}

variable "access_log_format" {
  description = "Single-line access log format string (JSON recommended)."
  type        = string
  default     = null
}
