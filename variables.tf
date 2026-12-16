variable "data_factory_trigger_custom_events" {
  description = <<EOT
Map of data_factory_trigger_custom_events, attributes below
Required:
    - data_factory_id
    - eventgrid_topic_id
    - events
    - name
    - pipeline (block):
        - name (required)
        - parameters (optional)
Optional:
    - activated
    - additional_properties
    - annotations
    - description
    - subject_begins_with
    - subject_ends_with
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    data_factory_id       = string
    eventgrid_topic_id    = string
    events                = set(string)
    name                  = string
    activated             = optional(bool)
    additional_properties = optional(map(string))
    annotations           = optional(list(string))
    description           = optional(string)
    subject_begins_with   = optional(string)
    subject_ends_with     = optional(string)
    pipeline = list(object({
      name       = string
      parameters = optional(map(string))
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        length(v.pipeline) >= 1
      )
    ])
    error_message = "Each pipeline list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        can(regex("^[A-Za-z0-9_][^<>*#.%&:\\\\+?/]*$", v.name))
      )
    ])
    error_message = "invalid name, see https://docs.microsoft.com/azure/data-factory/naming-rules"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        can(regex("^(/[^/]+/[^/]+)+$", v.eventgrid_topic_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        alltrue([for item in v.pipeline : (can(regex("^[A-Za-z0-9_][^<>*#.%&:\\\\+?/]*$", item.name)))])
      )
    ])
    error_message = "invalid name, see https://docs.microsoft.com/azure/data-factory/naming-rules"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        v.annotations == null || (alltrue([for x in v.annotations : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        v.subject_begins_with == null || (length(v.subject_begins_with) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_custom_events : (
        v.subject_ends_with == null || (length(v.subject_ends_with) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}

