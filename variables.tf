variable "api_management_identity_provider_googles" {
  description = <<EOT
Map of api_management_identity_provider_googles, attributes below
Required:
    - api_management_name
    - client_id
    - client_secret
    - client_secret_key_vault_id (optional, alternative to client_secret)
    - client_secret_key_vault_secret_name (optional, alternative to client_secret)
    - resource_group_name
EOT

  type = map(object({
    api_management_name                 = string
    client_id                           = string
    client_secret                       = string
    client_secret_key_vault_id          = optional(string)
    client_secret_key_vault_secret_name = optional(string)
    resource_group_name                 = string
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_googles : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_googles : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_googles : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_googles : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_googles : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_googles : (
        can(regex("^[A-Za-z0-9-]+\\.apps\\.googleusercontent\\.com$", v.client_id))
      )
    ])
    error_message = "must start with an identifier containing alphanumeric characters and hyphens and end with '.apps.googleusercontent.com'"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_googles : (
        length(v.client_secret) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

