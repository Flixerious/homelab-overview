variable "name" { type = string }
variable "vmid" { type = number }
variable "node_name" { type = string }
variable "template_id" { type = number }

variable "cores" {
  type    = number
  default = 2
}

variable "memory" {
  type    = number
  default = 4096
}

variable "cpu_type" {
  type    = string
  default = "x86-64-v2-AES"
}

variable "disk_placement" {
  type    = string
  default = "local-lvm"
}

variable "disk_size" {
  type    = number
  default = 30
}

variable "network_bridge" {
  type    = string
  default = "vmbr0"
}

variable "network_vlan" {
  type    = number
  default = null
}

variable "network_mac" {
  type    = string
  default = null
}

variable "started" {
  type    = bool
  default = true
}
