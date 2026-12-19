terraform {
  required_version = ">= 1.10"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">=0.111.0"
    }
  }
}

resource "proxmox_virtual_environment_vm" "k8s_node" {
  name      = var.name
  vm_id     = var.vmid
  node_name = var.node_name
  started   = var.started

  clone {
    vm_id   = var.template_id
    full    = true
    retries = 2
  }

  cpu {
    cores = var.cores
    type  = var.cpu_type
  }

  memory {
    dedicated = var.memory
  }

  network_device {
    bridge      = var.network_bridge
    model       = "virtio"
    vlan_id     = var.network_vlan
    firewall    = false
    mac_address = var.network_mac
  }

  disk {
    datastore_id = var.disk_placement
    interface    = "scsi0"
    size         = var.disk_size
    discard      = "on"
    ssd          = true
  }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }

  agent {
    enabled = true
  }

  lifecycle {
    ignore_changes = [initialization, cdrom]
  }
}