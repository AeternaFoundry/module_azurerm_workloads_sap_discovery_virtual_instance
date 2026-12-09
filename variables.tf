variable "workloads_sap_discovery_virtual_instances" {
  description = <<EOT
Map of workloads_sap_discovery_virtual_instances, attributes below
Required:
    - central_server_virtual_machine_id
    - environment
    - location
    - name
    - resource_group_name
    - sap_product
Optional:
    - managed_resource_group_name
    - managed_resources_network_access_type
    - managed_storage_account_name
    - tags
    - identity (block):
        - identity_ids (required)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    central_server_virtual_machine_id     = string
    environment                           = string
    location                              = string
    name                                  = string
    resource_group_name                   = string
    sap_product                           = string
    managed_resource_group_name           = optional(string)
    managed_resources_network_access_type = optional(string)
    managed_storage_account_name          = optional(string)
    tags                                  = optional(map(string))
    identity = optional(object({
      identity_ids = set(string)
      type         = string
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
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        can(regex("^[A-Z][A-Z0-9][A-Z0-9]$", v.name))
      )
    ])
    error_message = "[from validate.SAPVirtualInstanceName: must match ^[A-Z][A-Z0-9][A-Z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        contains(["NonProd", "Prod"], v.environment)
      )
    ])
    error_message = "must be one of: NonProd, Prod"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        contains(["ECC", "Other", "S4HANA"], v.sap_product)
      )
    ])
    error_message = "must be one of: ECC, Other, S4HANA"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.managed_resource_group_name == null || (length(v.managed_resource_group_name) <= 90)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.managed_resource_group_name == null || (!endswith(v.managed_resource_group_name, "."))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.managed_resource_group_name == null || (length(v.managed_resource_group_name) != 0)
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.managed_resource_group_name == null || (can(regex("^[-\\w._()]+$", v.managed_resource_group_name)))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.managed_resources_network_access_type == null || (contains(["Private", "Public"], v.managed_resources_network_access_type))
      )
    ])
    error_message = "must be one of: Private, Public"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.managed_storage_account_name == null || (can(regex("\\A([a-z0-9]{3,24})\\z", v.managed_storage_account_name)))
      )
    ])
    error_message = "can only consist of lowercase letters and numbers, and must be between 3 and 24 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.identity == null || (contains(["UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: UserAssigned"
  }
  validation {
    condition = alltrue([
      for k, v in var.workloads_sap_discovery_virtual_instances : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 8 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

