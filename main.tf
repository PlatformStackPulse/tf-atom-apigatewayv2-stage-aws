resource "aws_apigatewayv2_stage" "this" {
  count = local.enabled ? 1 : 0

  api_id      = var.api_id
  name        = var.stage_name
  auto_deploy = var.auto_deploy

  dynamic "default_route_settings" {
    for_each = var.default_route_settings == null ? [] : [var.default_route_settings]
    content {
      throttling_burst_limit = default_route_settings.value.throttling_burst_limit
      throttling_rate_limit  = default_route_settings.value.throttling_rate_limit
    }
  }

  dynamic "access_log_settings" {
    for_each = var.access_log_destination_arn == null ? [] : [1]
    content {
      destination_arn = var.access_log_destination_arn
      format          = var.access_log_format
    }
  }

  tags = local.tags
}
