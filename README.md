# terraform-rohanmatre-api-gateway

Terraform wrapper module for [cloudposse/api-gateway/aws](https://registry.terraform.io/modules/cloudposse/api-gateway/aws/latest).

This module exposes the full variable surface of the upstream REST API Gateway module with sensible defaults, a `locals.tf` layer for derived configuration (e.g. auto-deriving `stage_name` from `environment`/`stage`, auto-enabling X-Ray when `data_trace_enabled = true`), and input validation for `endpoint_type` and `logging_level`.

---

## Usage

### Basic REGIONAL API (OpenAPI spec)

```hcl
module "api_gateway" {
  source = "../../"

  name        = "my-api"
  namespace   = "eg"
  environment = "dev"
  stage       = "v1"

  openapi_config = yamldecode(file("${path.module}/openapi.yaml"))

  logging_level   = "INFO"
  metrics_enabled = true

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}
```

### Private API with VPC Link

```hcl
module "api_gateway" {
  source = "../../"

  name        = "private-api"
  namespace   = "eg"
  environment = "prod"

  endpoint_type            = "PRIVATE"
  private_link_target_arns = ["arn:aws:elasticloadbalancing:us-east-1:012345678901:loadbalancer/net/my-nlb/abc123"]
  vpc_endpoints            = ["vpce-0123456789abcdef0"]

  # Resource policy required for PRIVATE APIs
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

  logging_level        = "INFO"
  metrics_enabled      = true
  xray_tracing_enabled = true

  tags = {
    Terraform   = "true"
    Environment = "prod"
  }
}
```

### Full Observability (X-Ray + Data Trace + Metrics)

```hcl
module "api_gateway" {
  source = "../../"

  name        = "observed-api"
  namespace   = "eg"
  environment = "prod"

  openapi_config = yamldecode(file("${path.module}/openapi.yaml"))

  logging_level        = "INFO"
  metrics_enabled      = true
  xray_tracing_enabled = true  # also auto-enabled by locals.tf when data_trace_enabled = true
  data_trace_enabled   = true

  throttling_burst_limit = 500
  throttling_rate_limit  = 1000

  tags = {
    Terraform   = "true"
    Environment = "prod"
  }
}
```

---

## Conditional Creation

Set `enabled = false` to prevent any resources from being created (uses the upstream `cloudposse/label/null` context pattern):

```hcl
module "api_gateway" {
  source = "../../"
  enabled = false
  # ... other vars
}
```

---

## null-label Context

This module is fully compatible with the [cloudposse/label/null](https://registry.terraform.io/modules/cloudposse/label/null/latest) context pattern. You can pass the entire context object from a parent label module:

```hcl
module "this" {
  source  = "cloudposse/label/null"
  version = "0.25.0"

  namespace   = "eg"
  environment = "prod"
  stage       = "v2"
  name        = "api"
}

module "api_gateway" {
  source  = "../../"
  context = module.this.context
}
```

---

## Important Notes

- **`stage_name`** is auto-derived from `environment` → `stage` → `"default"` via `locals.tf` when not set explicitly.
- **X-Ray tracing** is automatically enabled when `data_trace_enabled = true` (data trace requires active tracing).
- **PRIVATE endpoints** require a `rest_api_policy` that allows access from specific VPC endpoints, and `vpc_endpoints` must be specified.
- The upstream module manages account-level settings (CloudWatch role) separately via the `account-settings` submodule — this wrapper does not include that submodule.

---

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 0.13 |
| aws | >= 3.0 |

## Inputs

See [variables.tf](./variables.tf) for the full list. All variables are optional.

| Variable | Default | Description |
|---|---|---|
| `openapi_config` | `{}` | OpenAPI specification for the API |
| `endpoint_type` | `REGIONAL` | `PUBLIC`, `PRIVATE`, or `REGIONAL` |
| `stage_name` | (auto-derived) | Deployment stage name |
| `logging_level` | `INFO` | `OFF`, `INFO`, or `ERROR` |
| `metrics_enabled` | `false` | Enable CloudWatch metrics |
| `xray_tracing_enabled` | `false` | Enable X-Ray tracing |
| `data_trace_enabled` | `false` | Enable data trace logging |
| `throttling_burst_limit` | `-1` | API burst limit (-1 = unlimited) |
| `throttling_rate_limit` | `-1` | API rate limit (-1 = unlimited) |

## Outputs

| Output | Description |
|--------|-------------|
| `arn` | ARN of the REST API |
| `id` | ID of the REST API |
| `created_date` | Date the REST API was created |
| `root_resource_id` | Resource ID of the REST API's root |
| `execution_arn` | Execution ARN for use in Lambda permissions |
| `invoke_url` | URL to invoke the REST API |
| `stage_arn` | ARN of the gateway stage |
| `log_group_name` | Name of the CloudWatch log group |

## License

Apache-2.0 Licensed.
