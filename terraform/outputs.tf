output "api_invoke_url" {
  description = "Base invoke URL for the HTTP API"
  value       = aws_apigatewayv2_stage.default.invoke_url
}

output "webhook_url" {
  description = "Full webhook endpoint URL"
  value       = "${aws_apigatewayv2_stage.default.invoke_url}/webhook"
}
