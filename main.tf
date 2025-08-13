terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
  version = "3.0.2-rc03"
    }
  }
}

provider "proxmox" {
  pm_api_url           = "https://proxmox2.smileshosting.com/api2/json"
  pm_api_token_id      = "terraform-prov@pve!mytoken"
  pm_api_token_secret  = "52e6ef43-a91e-4837-9e2e-b50da6ea7d49"
  pm_tls_insecure      = true
  pm_debug            = true
}

locals {
  vm_types = {
    small = {
      name = "${var.vm_name}-small"
      spec = var.vm_specs["small"]
    }
    large = {
      name = "${var.vm_name}-large"
      spec = var.vm_specs["large"]
    }
  }
}

resource "proxmox_vm_qemu" "example" {
  for_each = local.vm_types
  scsihw = "virtio-scsi-pci"
  full_clone = true
  pool = "shared-pool"
  ciuser     = "ubuntu"
  cipassword = "YAKINIKU8ki29"
  # Cloud-init DNS settings (use Proxmox host settings)
  nameserver = ""
  searchdomain = ""
  ipconfig0 = "ip=dhcp"
  name        = each.value.name
  target_node = "pve2"
  clone       = "ubuntu-21.04-template"
  cpu {
    cores = each.value.spec.cores
    type  = "kvm64"
  }
  memory      = each.value.spec.memory
  disk {
    slot    = "scsi0"
    size    = each.value.spec.storage
    type    = "disk"
    storage = "local-lvm"
  }
  disk {
    slot    = "ide2"
    type    = "cloudinit"
    storage = "local-lvm"
  }
  network {
    id     = 0
    model  = "virtio"
    bridge = "intranet"
  }
  serial {
    id   = 0
    type = "socket"
  }
}