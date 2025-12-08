variable "vm_name" {
  description = "Name of the VM to create"
}

variable "vm_count" {
  description = "Number of VMs to create"
  type        = number
  default     = 1
}
