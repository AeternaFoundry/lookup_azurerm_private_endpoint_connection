variable "private_endpoint_connection_lookup" {
  description = <<EOT
Map of private_endpoint_connection_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.private_endpoint_connection_lookup : (
        can(regex("^[a-zA-Z\\d]$|^[a-zA-Z\\d][a-zA-Z\\d-_.]{0,78}[a-zA-Z\\d_]$", v.name))
      )
    ])
    error_message = "must be between 1 - 80 characters long, begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, periods, hyphens or underscores"
  }
  validation {
    condition = alltrue([
      for k, v in var.private_endpoint_connection_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.private_endpoint_connection_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.private_endpoint_connection_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.private_endpoint_connection_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

