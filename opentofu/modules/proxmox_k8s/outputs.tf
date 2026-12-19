output "mac_address" {
  value = proxmox_virtual_environment_vm.k8s_node.network_device[0].mac_address
}

output "vmid" {
  value = proxmox_virtual_environment_vm.k8s_node.vm_id
}

output "ip_address" {
  value = try(proxmox_virtual_environment_vm.k8s_node.ipv4_addresses[0], null)
}