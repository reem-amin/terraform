variable "vm_name" {
  description = "Name of the VM to create"
  type        = string
}

variable "vm_count" {
  description = "Number of VMs to create"
  type        = number
  default     = 1
}

variable "target_node" {
  description = "Proxmox node to create the VM on"
  type        = string
}

variable "clone_template" {
  description = "Template to clone from"
  type        = string
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 2
}

variable "memory" {
  description = "RAM in MB"
  type        = number
  default     = 2048
}

variable "disk_size" {
  description = "Disk size for VM"
  type        = string
  default     = "10G"
}

variable "disk_storage" {
  description = "Storage for disk"
  type        = string
  default     = "local"
}

variable "network_bridge" {
  description = "Network bridge"
  type        = string
  default     = "vmbr0"
}

