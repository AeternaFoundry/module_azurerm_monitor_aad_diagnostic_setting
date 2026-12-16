variable "monitor_aad_diagnostic_settings" {
  description = <<EOT
Map of monitor_aad_diagnostic_settings, attributes below
Required:
    - name
Optional:
    - eventhub_authorization_rule_id
    - eventhub_name
    - log_analytics_workspace_id
    - storage_account_id
    - enabled_log (block):
        - category (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                           = string
    eventhub_authorization_rule_id = optional(string)
    eventhub_name                  = optional(string)
    log_analytics_workspace_id     = optional(string)
    storage_account_id             = optional(string)
    enabled_log = optional(list(object({
      category = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.monitor_aad_diagnostic_settings : (
        (!can(regex("[<>*%&:\\\\?+\\/]+", v.name))) && (length(v.name) >= 1 && length(v.name) <= 260)
      )
    ])
    error_message = "all of: characters <, >, *, %, &, :, \\, ?, +, / are not allowed; must be between 1 and 260 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_aad_diagnostic_settings : (
        v.eventhub_name == null || (can(regex("^[a-zA-Z0-9]([-._a-zA-Z0-9]{0,48}[a-zA-Z0-9])?$", v.eventhub_name)))
      )
    ])
    error_message = "The event hub name can contain only letters, numbers, periods (.), hyphens (-),and underscores (_), up to 50 characters, and it must begin and end with a letter or number."
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_aad_diagnostic_settings : (
        v.eventhub_authorization_rule_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.eventhub_authorization_rule_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_aad_diagnostic_settings : (
        v.log_analytics_workspace_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.monitor_aad_diagnostic_settings : (
        v.storage_account_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

