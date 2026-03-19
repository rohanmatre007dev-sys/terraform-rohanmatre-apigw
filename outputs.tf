################################################################################
# REST API
################################################################################

output "arn" {
  description = "The ARN of the REST API"
  value       = module.api_gateway.arn
}

output "id" {
  description = "The ID of the REST API"
  value       = module.api_gateway.id
}

output "created_date" {
  description = "The date the REST API was created"
  value       = module.api_gateway.created_date
}

output "root_resource_id" {
  description = "The resource ID of the REST API's root"
  value       = module.api_gateway.root_resource_id
}

################################################################################
# Execution & Invocation
################################################################################

output "execution_arn" {
  description = "The execution ARN part to be used in lambda_permission's source_arn when allowing API Gateway to invoke a Lambda function, e.g., arn:aws:execute-api:eu-west-2:123456789012:z4675bid1j, which can be concatenated with allowed stage, method and resource path."
  value       = module.api_gateway.execution_arn
}

output "invoke_url" {
  description = "The URL to invoke the REST API"
  value       = module.api_gateway.invoke_url
}

################################################################################
# Stage
################################################################################

output "stage_arn" {
  description = "The ARN of the gateway stage"
  value       = module.api_gateway.stage_arn
}

################################################################################
# Logging
################################################################################

output "log_group_name" {
  description = "The name of the Cloudwatch log group"
  value       = module.api_gateway.log_group_name
}
