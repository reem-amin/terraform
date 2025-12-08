terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "~> 2.9"
    }
  }
}


resource "proxmox_vm_qemu" "vm" {
  count       = var.vm_count
  name        = "${var.vm_name}-${count.index + 1}"
  target_node = var.target_node

  clone      = var.clone_template
  full_clone = true

  cores   = var.cores
  memory  = var.memory
  scsihw  = "virtio-scsi-pci"
  bootdisk = "scsi0"

  disk {
    size    = var.disk_size
    type    = "scsi"
    storage = var.disk_storage
  }

  network {
    model  = "virtio"
    bridge = var.network_bridge
  }
}

