variable "vm_specs" {
  description = "Map of VM specs for different VM types."
  type = map(object({
    memory  = number
    cores   = number
    storage = string
  }))
  default = {
    small = {
      memory  = 1024
      cores   = 1
      storage = "16G"
    }
    medium = {
      memory  = 2048
      cores   = 2
      storage = "32G"
    }
    large = {
      memory  = 4096
      cores   = 4
      storage = "64G"
    }
  }
}

variable "vm_type" {
  description = "Type of VM to deploy (small, medium, large)."
  type        = string
  default     = "medium"
}
