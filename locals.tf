locals {
  # Fall back stage_name to var.environment when not explicitly set,
  # then to var.stage, then to "default" as a safe sentinel
  stage_name = (
    var.stage_name != "" ? var.stage_name :
    var.environment != null ? var.environment :
    var.stage != null ? var.stage :
    "default"
  )

  # Derive whether X-Ray tracing should be enabled:
  # auto-enable when data_trace_enabled is true (data trace requires tracing active)
  xray_tracing_enabled = var.xray_tracing_enabled || var.data_trace_enabled

  # Convenience: indicates whether this is a private API
  is_private = var.endpoint_type == "PRIVATE"
}
