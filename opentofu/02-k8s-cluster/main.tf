locals {
  default_template_by_node = {
    pve-01 = 9001
    pve-02 = 9002
    pve-03 = 9003
    pve-04 = 9004
    pve-05 = 9005
  }
}

### Control-plane ноды
module "control_planes" {
  source   = "../modules/proxmox_k8s"
  for_each = var.k8s_cluster.control_planes

  name           = each.key
  vmid           = each.value.vmid
  node_name      = each.value.node_name
  template_id    = local.default_template_by_node[each.value.node_name]
  cores          = each.value.cores
  memory         = each.value.memory
  disk_size      = each.value.disk_size
  disk_placement = var.k8s_cluster.disk_placement
  network_vlan   = var.k8s_cluster.vlan_id
  network_mac    = each.value.mac
}

#### Worker ноды
module "workers" {
  source   = "../modules/proxmox_k8s"
  for_each = var.k8s_cluster.workers

  name           = each.key
  vmid           = each.value.vmid
  node_name      = each.value.node_name
  template_id    = local.default_template_by_node[each.value.node_name]
  cores          = each.value.cores
  memory         = each.value.memory
  disk_size      = each.value.disk_size
  disk_placement = var.k8s_cluster.disk_placement
  network_vlan   = var.k8s_cluster.vlan_id
  network_mac    = each.value.mac

}