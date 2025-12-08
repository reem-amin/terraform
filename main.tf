terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "~> 2.9"
    }
  }
}

provider "proxmox" {
  pm_api_url      = "https://10.116.21.71:8006/api2/json"
  pm_user         = "root@pam"
  pm_password     = "VPSie1234@"
  pm_tls_insecure = true
}

resource "proxmox_vm_qemu" "vm" {
  count       = var.vm_count
  name        = "${var.vm_name}-${count.index + 1}"
  target_node = "s1vpsie01"

  clone      = "Ubuntu-24"
  full_clone = true

  cores   = 2
  memory  = 2048
  scsihw  = "virtio-scsi-pci"
  bootdisk = "scsi0"

  disk {
    size    = "10G"
    type    = "scsi"
    storage = "local"
  }

  network {
    model  = "virtio"
    bridge = "vmbr0"
  }
}

