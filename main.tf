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

<<<<<<< HEAD
resource "proxmox_vm_qemu" "vm" {
  count       = var.vm_count
  name        = "${var.vm_name}-${count.index + 1}"
  target_node = "s1vpsie01"
=======
module "my_vms" {
  source = "./modules/proxmox_vm_module"
>>>>>>> 1ac19f1 (update)

  vm_name        = "myvm"
  vm_count       = 3
  target_node    = "s1vpsie01"
  clone_template = "Ubuntu-24"
  cores          = 2
  memory         = 2048
  disk_size      = "10G"
  disk_storage   = "local"
  network_bridge = "vmbr0"
}

