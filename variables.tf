variable "sentinel_watchlists" {
  description = <<EOT
Map of sentinel_watchlists, attributes below
Required:
    - display_name
    - item_search_key
    - log_analytics_workspace_id
    - name
Optional:
    - default_duration
    - description
    - labels
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    display_name               = string
    item_search_key            = string
    log_analytics_workspace_id = string
    name                       = string
    default_duration           = optional(string)
    description                = optional(string)
    labels                     = optional(list(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlists : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlists : (
        can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_workspace_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlists : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlists : (
        length(v.item_search_key) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlists : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_watchlists : (
        v.labels == null || (alltrue([for x in v.labels : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

