variable "sentinel_log_analytics_workspace_onboardings" {
  description = <<EOT
Map of sentinel_log_analytics_workspace_onboardings, attributes below
Required:
    - workspace_id
Optional:
    - customer_managed_key_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    workspace_id                 = string
    customer_managed_key_enabled = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_log_analytics_workspace_onboardings : (
        can(regex("^(/[^/]+/[^/]+)+$", v.workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

