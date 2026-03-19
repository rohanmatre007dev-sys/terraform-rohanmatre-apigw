provider "aws" {
  region = "us-east-1"
}

################################################################################
# Advanced REST API Gateway
# Demonstrates: X-Ray, data trace, custom access log format, throttling,
#               resource policy, VPC link (NLB), null-label context chaining
################################################################################

# Build a shared label context for chaining
module "label" {
  source  = "cloudposse/label/null"
  version = "0.25.0"

  namespace   = "eg"
  environment = "prod"
  stage       = "v1"
  name        = "advanced-api"

  tags = {
    Terraform  = "true"
    CostCenter = "platform"
  }
}

################################################################################
# REGIONAL API with full observability and throttling
################################################################################

module "api_gateway_regional" {
  source = "../../"

  # Inherit context from label module
  context = module.label.context

  openapi_config = yamldecode(file("${path.module}/openapi.yaml"))

  endpoint_type = "REGIONAL"
  stage_name    = "prod"

  # Full observability
  logging_level        = "INFO"
  metrics_enabled      = true
  xray_tracing_enabled = true
  data_trace_enabled   = false # set true only for deep debugging — verbose & costly

  # Custom access log format (JSON, adds custom fields)
  access_log_format = jsonencode({
    requestTime            = "$context.requestTime"
    requestId              = "$context.requestId"
    httpMethod             = "$context.httpMethod"
    path                   = "$context.path"
    resourcePath           = "$context.resourcePath"
    status                 = "$context.status"
    responseLatency        = "$context.responseLatency"
    xrayTraceId            = "$context.xrayTraceId"
    integrationRequestId   = "$context.integration.requestId"
    functionResponseStatus = "$context.integration.status"
    integrationLatency     = "$context.integration.latency"
    ip                     = "$context.identity.sourceIp"
    userAgent              = "$context.identity.userAgent"
    principalId            = "$context.authorizer.principalId"
  })

  # Throttling — protect downstream services
  throttling_burst_limit = 500
  throttling_rate_limit  = 1000

  # Resource policy — restrict to specific AWS account
  rest_api_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = { AWS = "arn:aws:iam::012345678901:root" }
        Action    = "execute-api:Invoke"
        Resource  = "execute-api:/*"
      }
    ]
  })

  # IAM permissions boundary for the CloudWatch logging role
  permissions_boundary = "arn:aws:iam::012345678901:policy/OrgPermissionsBoundary"
}

################################################################################
# PRIVATE API with VPC Link (NLB backend)
################################################################################

module "api_gateway_private" {
  source = "../../"

  name        = "private-api"
  namespace   = "eg"
  environment = "prod"
  attributes  = ["internal"]

  openapi_config = yamldecode(file("${path.module}/openapi-private.yaml"))

  endpoint_type = "PRIVATE"

  # VPC Link to a Network Load Balancer
  private_link_target_arns = [
    "arn:aws:elasticloadbalancing:us-east-1:012345678901:loadbalancer/net/my-internal-nlb/abc123def456"
  ]

  # VPC Endpoint IDs that are allowed to invoke the private API
  vpc_endpoints = ["vpce-0123456789abcdef0"]

  # PRIVATE APIs require an explicit resource policy
  rest_api_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = "*"
        Action    = "execute-api:Invoke"
        Resource  = "execute-api:/*"
        Condition = {
          StringEquals = {
            "aws:SourceVpce" = "vpce-0123456789abcdef0"
          }
        }
      }
    ]
  })

  logging_level        = "ERROR"
  metrics_enabled      = true
  xray_tracing_enabled = true

  throttling_burst_limit = 200
  throttling_rate_limit  = 500

  tags = {
    Terraform   = "true"
    Environment = "prod"
    Example     = "advanced-private"
  }
}
