provider "aws" {
  region = "us-east-1"
}

################################################################################
# Basic REGIONAL REST API Gateway
################################################################################

module "api_gateway" {
  source = "../../"

  name        = "basic-api"
  namespace   = "eg"
  environment = "dev"

  # Inline OpenAPI spec — in real usage point to a file:
  # openapi_config = yamldecode(file("${path.module}/openapi.yaml"))
  openapi_config = {
    openapi = "3.0.1"
    info = {
      title   = "Basic API"
      version = "1.0"
    }
    paths = {
      "/health" = {
        get = {
          x-amazon-apigateway-integration = {
            type                = "MOCK"
            requestTemplates    = { "application/json" = "{\"statusCode\": 200}" }
            responses           = { default = { statusCode = "200" } }
            passthroughBehavior = "WHEN_NO_MATCH"
          }
          responses = {
            "200" = { description = "OK" }
          }
        }
      }
    }
  }

  endpoint_type = "REGIONAL"

  # Logging
  logging_level   = "INFO"
  metrics_enabled = true

  # Throttling (tune for dev)
  throttling_burst_limit = 100
  throttling_rate_limit  = 50

  tags = {
    Terraform   = "true"
    Environment = "dev"
    Example     = "basic"
  }
}
