variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-south-1"
}

variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
  default     = "webhook-receiver"
}
