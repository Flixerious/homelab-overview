resource "proxmox_cloned_vm" "vm" {
  for_each = { for k, v in var.vms : k => v if v.type == "clone" }


  name      = each.key
  id        = each.value.vmid
  node_name = each.value.node_name
  started   = each.value.vm_started


  clone = {
    source_vm_id = coalesce(each.value.template, lookup(local.default_template_by_node, each.value.node_name, null))
    full         = each.value.fullness
    retries      = 2
  }

  cpu = {
    cores = each.value.cores
    type  = each.value.cpu_type
  }

  memory = {
    size = each.value.memory

  }

  network = {
    net0 = {
      bridge      = each.value.network_bridge
      model       = each.value.network_model
      tag         = each.value.network_vlan
      firewall    = each.value.network_firewall
      mac_address = each.value.network_mac
    }
  }

  disk = {
    scsi0 = {
      datastore_id = each.value.disk_placement
      size_gb      = each.value.disk_size
      discard      = each.value.disk_discard
      ssd          = each.value.disk_ssd
    }
  }


}



resource "proxmox_virtual_environment_vm" "iso_vm" {

  for_each = { for k, v in var.vms : k => v if v.type == "iso" }


  name          = each.key
  vm_id         = each.value.vmid
  node_name     = each.value.node_name
  bios          = each.value.bios
  machine       = each.value.machine_type
  reboot        = each.value.reboot
  scsi_hardware = each.value.scsi_hardware


  cpu {
    cores = each.value.cores
    type  = each.value.cpu_type
  }

  memory {
    dedicated = each.value.memory
  }

  network_device {
    bridge      = each.value.network_bridge
    firewall    = each.value.network_firewall
    mac_address = each.value.network_mac
    model       = each.value.network_model
    vlan_id     = each.value.network_vlan
  }


  dynamic "disk" {
    for_each = each.value.disks != null ? each.value.disks : [
      {
        datastore_id = each.value.disk_placement
        interface    = each.value.disk_interface
        size         = each.value.disk_size
        discard      = each.value.disk_discard
        file_format  = each.value.disk_file_format
        ssd          = each.value.disk_ssd
        iothread     = each.value.disk_iothread
      }
    ]

    content {
      datastore_id = disk.value.datastore_id
      interface    = disk.value.interface
      size         = disk.value.size
      discard      = disk.value.discard
      file_format  = disk.value.file_format
      ssd          = disk.value.ssd
      iothread     = disk.value.iothread
    }
  }


  operating_system {
    type = each.value.os_type
  }

  agent {
    enabled = each.value.agent
    timeout = "10s"
    wait_for_ip {
      disabled = true
    }
  }


  cdrom {
    file_id   = each.value.iso_file
    interface = "ide2"
  }

  boot_order = ["ide2", "scsi0"]

  lifecycle {
    ignore_changes = [cdrom, boot_order, network_device]
  }

}


resource "proxmox_virtual_environment_container" "lxc" {

  for_each = var.lxcs


  node_name    = each.value.node_name
  vm_id        = each.value.vmid
  started      = each.value.lxc_started
  unprivileged = each.value.unprivileged


  operating_system {
    template_file_id = local.os_templates[each.value.os].template
    type             = local.os_templates[each.value.os].type
  }

  initialization {
    hostname = each.key
    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = each.value.network_gw
      }
    }
    user_account {
      password = var.root_password
      keys     = [var.ssh_key]
    }
  }


  cpu {
    cores = each.value.cores
  }

  disk {
    datastore_id = each.value.disk_placement
    size         = each.value.disk_size
  }

  memory {
    dedicated = each.value.memory
    swap      = each.value.swap_size
  }

  network_interface {
    name        = each.value.network_name
    bridge      = each.value.network_bridge
    firewall    = each.value.network_firewall
    vlan_id     = each.value.network_vlan
    mac_address = each.value.network_mac
  }

  features {
    nesting = each.value.nesting
  }

  lifecycle {
    ignore_changes = [initialization, operating_system]
  }

  timeout_delete = 60
}