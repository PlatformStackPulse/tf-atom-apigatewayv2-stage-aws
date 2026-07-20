output "id" {
  description = "The stage identifier."
  value       = try(aws_apigatewayv2_stage.this[0].id, null)
}

output "name" {
  description = "The stage name."
  value       = try(aws_apigatewayv2_stage.this[0].name, null)
}

output "arn" {
  description = "The ARN of the stage."
  value       = try(aws_apigatewayv2_stage.this[0].arn, null)
}

output "execution_arn" {
  description = "The execution ARN of the stage (for use in Lambda permission source ARNs)."
  value       = try(aws_apigatewayv2_stage.this[0].execution_arn, null)
}

output "invoke_url" {
  description = "The URL to invoke the API pointing to the stage."
  value       = try(aws_apigatewayv2_stage.this[0].invoke_url, null)
}
