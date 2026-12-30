variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "storage_name" {
  type = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_name))
    error_message = "Storage name must contain 3-24 lowercase letters or digits."
  }
}
