output "vm_type" {
  description = "The selected VM type."
  value       = var.vm_type
}

output "vm_specs" {
  description = "Specs for the selected VM type."
  value       = var.vm_specs[var.vm_type]
}
output "vm_name" {
  description = "The name of the created VM."
  value       = var.vm_name
}

output "ipv4_addresses" {
  description = "The IPv4 addresses of all created VMs."
  value       = [for vm in proxmox_vm_qemu.example : vm.default_ipv4_address]
}
