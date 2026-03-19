################################################################################
# Regional API
################################################################################

output "regional_arn" {
  description = "The ARN of the REGIONAL REST API"
  value       = module.api_gateway_regional.arn
}

output "regional_id" {
  description = "The ID of the REGIONAL REST API"
  value       = module.api_gateway_regional.id
}

output "regional_created_date" {
  description = "The date the REGIONAL REST API was created"
  value       = module.api_gateway_regional.created_date
}

output "regional_invoke_url" {
  description = "The URL to invoke the REGIONAL REST API"
  value       = module.api_gateway_regional.invoke_url
}

output "regional_execution_arn" {
  description = "The execution ARN of the REGIONAL REST API — use in Lambda permission source_arn"
  value       = module.api_gateway_regional.execution_arn
}

output "regional_root_resource_id" {
  description = "The resource ID of the REGIONAL REST API's root"
  value       = module.api_gateway_regional.root_resource_id
}

output "regional_stage_arn" {
  description = "The ARN of the REGIONAL API gateway stage"
  value       = module.api_gateway_regional.stage_arn
}

output "regional_log_group_name" {
  description = "The name of the CloudWatch log group for the REGIONAL API"
  value       = module.api_gateway_regional.log_group_name
}

################################################################################
# Private API
################################################################################

output "private_arn" {
  description = "The ARN of the PRIVATE REST API"
  value       = module.api_gateway_private.arn
}

output "private_id" {
  description = "The ID of the PRIVATE REST API"
  value       = module.api_gateway_private.id
}

output "private_invoke_url" {
  description = "The URL to invoke the PRIVATE REST API (accessible only from within the VPC)"
  value       = module.api_gateway_private.invoke_url
}

output "private_execution_arn" {
  description = "The execution ARN of the PRIVATE REST API"
  value       = module.api_gateway_private.execution_arn
}

output "private_stage_arn" {
  description = "The ARN of the PRIVATE API gateway stage"
  value       = module.api_gateway_private.stage_arn
}

output "private_log_group_name" {
  description = "The name of the CloudWatch log group for the PRIVATE API"
  value       = module.api_gateway_private.log_group_name
}
