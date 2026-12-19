variable "proxmox_cluster_endpoint" { type = string }

variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

variable "k8s_cluster" {
  type = object({
    vmid_start     = number
    vlan_id        = optional(number)
    disk_placement = optional(string, "local-lvm")


    control_planes = map(object({
      node_name = string
      vmid      = number
      cores     = optional(number, 2)
      memory    = optional(number, 8192)
      disk_size = optional(number, 32)
      mac       = optional(string)
    }))
    workers = map(object({
      node_name = string
      vmid      = number
      cores     = optional(number, 4)
      memory    = optional(number, 16384)
      disk_size = optional(number, 50)
      mac       = optional(string)
    }))
  })
}

