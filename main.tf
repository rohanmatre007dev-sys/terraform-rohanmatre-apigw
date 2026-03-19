################################################################################
# API Gateway Module Wrapper
# Wraps cloudposse/api-gateway/aws
################################################################################

module "api_gateway" {
  source  = "cloudposse/api-gateway/aws"
  version = ">= 0.7.0"

  ################################################################################
  # API Configuration
  ################################################################################

  openapi_config           = var.openapi_config
  endpoint_type            = var.endpoint_type
  rest_api_policy          = var.rest_api_policy
  stage_name               = local.stage_name
  private_link_target_arns = var.private_link_target_arns
  vpc_endpoints            = var.vpc_endpoints

  ################################################################################
  # Logging & Monitoring
  ################################################################################

  access_log_format    = var.access_log_format
  logging_level        = var.logging_level
  data_trace_enabled   = var.data_trace_enabled
  metrics_enabled      = var.metrics_enabled
  xray_tracing_enabled = var.xray_tracing_enabled

  ################################################################################
  # Throttling
  ################################################################################

  throttling_burst_limit = var.throttling_burst_limit
  throttling_rate_limit  = var.throttling_rate_limit

  ################################################################################
  # IAM
  ################################################################################

  permissions_boundary = var.permissions_boundary
  iam_tags_enabled     = var.iam_tags_enabled

  ################################################################################
  # null-label / Context
  ################################################################################

  context             = var.context
  enabled             = var.enabled
  name                = var.name
  namespace           = var.namespace
  environment         = var.environment
  stage               = var.stage
  tenant              = var.tenant
  tags                = var.tags
  attributes          = var.attributes
  delimiter           = var.delimiter
  label_order         = var.label_order
  label_key_case      = var.label_key_case
  label_value_case    = var.label_value_case
  labels_as_tags      = var.labels_as_tags
  id_length_limit     = var.id_length_limit
  regex_replace_chars = var.regex_replace_chars
  descriptor_formats  = var.descriptor_formats
  additional_tag_map  = var.additional_tag_map
}
