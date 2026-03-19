################################################################################
# API Configuration
################################################################################

variable "openapi_config" {
  description = "The OpenAPI specification for the API"
  type        = any
  default     = {}
}

variable "endpoint_type" {
  description = "The type of the endpoint. One of - PUBLIC, PRIVATE, REGIONAL"
  type        = string
  default     = "REGIONAL"

  validation {
    condition     = contains(["PUBLIC", "PRIVATE", "REGIONAL"], var.endpoint_type)
    error_message = "endpoint_type must be one of: PUBLIC, PRIVATE, REGIONAL."
  }
}

variable "rest_api_policy" {
  description = "The IAM policy document for the API."
  type        = string
  default     = null
}

variable "stage_name" {
  description = "The name of the stage. Falls back to environment, then stage, then 'default' via locals.tf."
  type        = string
  default     = ""
}

variable "private_link_target_arns" {
  description = "A list of target ARNs for VPC Private Link"
  type        = list(string)
  default     = []
}

variable "vpc_endpoints" {
  description = "List of VPC Endpoint IDs to attach to the API Gateway"
  type        = list(string)
  default     = null
}

################################################################################
# Logging & Monitoring
################################################################################

variable "access_log_format" {
  description = "The format of the access log file."
  type        = string
  default     = <<-EOT
 {
	"requestTime": "$context.requestTime",
	"requestId": "$context.requestId",
	"httpMethod": "$context.httpMethod",
	"path": "$context.path",
	"resourcePath": "$context.resourcePath",
	"status": $context.status,
	"responseLatency": $context.responseLatency,
 "xrayTraceId": "$context.xrayTraceId",
 "integrationRequestId": "$context.integration.requestId",
	"functionResponseStatus": "$context.integration.status",
 "integrationLatency": "$context.integration.latency",
	"integrationServiceStatus": "$context.integration.integrationStatus",
 "authorizeResultStatus": "$context.authorize.status",
	"authorizerServiceStatus": "$context.authorizer.status",
	"authorizerLatency": "$context.authorizer.latency",
	"authorizerRequestId": "$context.authorizer.requestId",
 "ip": "$context.identity.sourceIp",
	"userAgent": "$context.identity.userAgent",
	"principalId": "$context.authorizer.principalId",
	"cognitoUser": "$context.identity.cognitoIdentityId",
 "user": "$context.identity.user"
}
EOT
}

variable "logging_level" {
  description = "The logging level of the API. One of - OFF, INFO, ERROR"
  type        = string
  default     = "INFO"

  validation {
    condition     = contains(["OFF", "INFO", "ERROR"], var.logging_level)
    error_message = "logging_level must be one of: OFF, INFO, ERROR."
  }
}

variable "data_trace_enabled" {
  description = "Whether data trace logging is enabled for this method, which effects the log entries pushed to Amazon CloudWatch Logs."
  type        = bool
  default     = false
}

variable "metrics_enabled" {
  description = "A flag to indicate whether to enable metrics collection."
  type        = bool
  default     = false
}

variable "xray_tracing_enabled" {
  description = "A flag to indicate whether to enable X-Ray tracing. Automatically enabled by locals.tf when data_trace_enabled = true."
  type        = bool
  default     = false
}

################################################################################
# Throttling
################################################################################

variable "throttling_burst_limit" {
  description = "The API request burst limit"
  type        = number
  default     = -1
}

variable "throttling_rate_limit" {
  description = "The API request rate limit"
  type        = number
  default     = -1
}

################################################################################
# IAM
################################################################################

variable "permissions_boundary" {
  description = "ARN of the policy that is used to set the permissions boundary for the IAM role"
  type        = string
  default     = ""
}

variable "iam_tags_enabled" {
  description = "Enable/disable tags on IAM roles and policies"
  type        = string
  default     = true
}

################################################################################
# null-label / Context
# These mirror the cloudposse/label/null interface so this wrapper
# can be chained with other Cloud Posse modules.
################################################################################

variable "context" {
  description = "Single object for setting entire context at once. See description of individual variables for details. Leave string and numeric variables as null to use default value. Individual variable settings (non-null) override settings in context object, except for attributes, tags, and additional_tag_map, which are merged."
  type        = any
  default = {
    additional_tag_map  = {}
    attributes          = []
    delimiter           = null
    descriptor_formats  = {}
    enabled             = true
    environment         = null
    id_length_limit     = null
    label_key_case      = null
    label_order         = []
    label_value_case    = null
    labels_as_tags      = ["unset"]
    name                = null
    namespace           = null
    regex_replace_chars = null
    stage               = null
    tags                = {}
    tenant              = null
  }
}

variable "enabled" {
  description = "Set to false to prevent the module from creating any resources"
  type        = bool
  default     = null
}

variable "name" {
  description = "ID element. Usually the component or solution name, e.g. 'app' or 'jenkins'. This is the only ID element not also included as a tag. The 'name' tag is set to the full id string. There is no tag with the value of the name input."
  type        = string
  default     = "api-gateway"
}

variable "namespace" {
  description = "ID element. Usually an abbreviation of your organization name, e.g. 'eg' or 'cp', to help ensure generated IDs are globally unique"
  type        = string
  default     = null
}

variable "environment" {
  description = "ID element. Usually used for region e.g. 'uw2', 'us-west-2', OR role 'prod', 'staging', 'dev', 'UAT'"
  type        = string
  default     = null
}

variable "stage" {
  description = "ID element. Usually used to indicate role, e.g. 'prod', 'staging', 'source', 'build', 'test', 'deploy', 'release'"
  type        = string
  default     = null
}

variable "tenant" {
  description = "ID element (Rarely used, not included by default). A customer identifier, indicating who this instance of a resource is for"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags (e.g. {'BusinessUnit': 'XYZ'}). Neither the tag keys nor the tag values will be modified by this module."
  type        = map(string)
  default     = {}
}

variable "attributes" {
  description = "ID element. Additional attributes (e.g. 'workers' or 'cluster') to add to id, in the order they appear in the list. New attributes are appended to the end of the list. The elements of the list are joined by the delimiter and treated as a single ID element."
  type        = list(string)
  default     = []
}

variable "delimiter" {
  description = "Delimiter to be used between ID elements. Defaults to - (hyphen). Set to '' to use no delimiter at all."
  type        = string
  default     = null
}

variable "label_order" {
  description = "The order in which the labels (ID elements) appear in the id. Defaults to [\"namespace\", \"environment\", \"stage\", \"name\", \"attributes\"]. You can omit any of the 6 labels (\"tenant\" is the 6th), but at least one must be present."
  type        = list(string)
  default     = null
}

variable "label_key_case" {
  description = "Controls the letter case of the tags keys (label names) for tags generated by this module. Does not affect keys of tags passed in via the tags input. Possible values: lower, title, upper. Default value: title."
  type        = string
  default     = null
}

variable "label_value_case" {
  description = "Controls the letter case of ID elements (labels) as included in id, set as tag values, and output by this module individually. Does not affect values of tags passed in via the tags input. Possible values: lower, title, upper and none (no transformation). Default value: lower."
  type        = string
  default     = null
}

variable "labels_as_tags" {
  description = "Set of labels (ID elements) to include as tags in the tags output. Default is to include all labels. Tags with empty values will not be included in the tags output. Set to [] to suppress all generated tags."
  type        = set(string)
  default     = ["default"]
}

variable "id_length_limit" {
  description = "Limit id to this many characters (minimum 6). Set to 0 for unlimited length. Set to null for keep the existing setting, which defaults to 0. Does not affect id_full."
  type        = number
  default     = null
}

variable "regex_replace_chars" {
  description = "Terraform regular expression (regex) string. Characters matching the regex will be removed from the ID elements. If not set, '/[^a-zA-Z0-9-]/' is used to remove all characters other than hyphens, letters and digits."
  type        = string
  default     = null
}

variable "descriptor_formats" {
  description = "Describe additional descriptors to be output in the descriptors output map. Map of maps. Keys are names of descriptors. Values are maps of the form { format = string labels = list(string) }."
  type        = any
  default     = {}
}

variable "additional_tag_map" {
  description = "Additional key-value pairs to add to each map in tags_as_list_of_maps. Not added to tags or id. This is for some rare cases where resources want additional configuration of tags and therefore take a list of maps with tag key, value, and additional configuration."
  type        = map(string)
  default     = {}
}
