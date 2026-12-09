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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

