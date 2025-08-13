variable "vm_name" {
	description = "Name of the VM to be created."
	type        = string
	default     = "nirajtest"
}

variable "vm_bridge" {
	description = "Network bridge to use for the VM."
	type        = string
	default     = "intranet"
}
