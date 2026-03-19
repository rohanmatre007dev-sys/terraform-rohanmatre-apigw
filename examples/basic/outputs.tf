output "arn" {
  description = "The ARN of the REST API"
  value       = module.api_gateway.arn
}

output "id" {
  description = "The ID of the REST API"
  value       = module.api_gateway.id
}

output "invoke_url" {
  description = "The URL to invoke the REST API"
  value       = module.api_gateway.invoke_url
}

output "execution_arn" {
  description = "The execution ARN — use this in Lambda permission source_arn"
  value       = module.api_gateway.execution_arn
}

output "root_resource_id" {
  description = "The resource ID of the REST API's root"
  value       = module.api_gateway.root_resource_id
}

output "stage_arn" {
  description = "The ARN of the gateway stage"
  value       = module.api_gateway.stage_arn
}

output "log_group_name" {
  description = "The name of the CloudWatch log group"
  value       = module.api_gateway.log_group_name
}
