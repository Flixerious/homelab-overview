output "vm_macs" {
  description = "MAC addresses of created VMs (use for DHCP reservations in OPNsense)"
  value = {
    for k, v in proxmox_cloned_vm.vm :
    k => try(v.network.net0.mac_address, null)
  }
}

output "lxc_macs" {
  description = "MAC addresses of created LXCs"
  value = {
    for k, v in proxmox_virtual_environment_container.lxc :
    k => try(v.network_interface[0].mac_address, null)
  }
}