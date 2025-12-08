output "vm_names" {
  value       = [for vm in proxmox_vm_qemu.vm : vm.name]
  description = "Names of the created VMs"
}
