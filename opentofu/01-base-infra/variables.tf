variable "proxmox_cluster_endpoint" {
  type        = string
  description = "Адрес веб-морды кластер (Например: https://192.168.20.111:8006/), передается из CI"
}

variable "proxmox_api_token" {
  type        = string
  sensitive   = true
  description = "API Token, созданный в UI c нужными правами в формате USER@REALM!TOKENID=UUID, передается из CI"
}

### Используется при создании lxc
variable "root_password" {
  type        = string
  sensitive   = true
  description = "Дефолтный пароль, передается через CI"
}


variable "ssh_key" {
  type        = string
  sensitive   = true
  description = "Дефолтный ключ ssh, передается через CI"
}


### Как описывать VM

variable "vms" {
  type = map(object({
    ### Обязательные параметры
    vmid      = number
    node_name = string

    # Тип операции (для выбора используемого ресура, iso для создания из обарза, 
    # clone по дефолту для клонирования из дефолтного образа ноды по маппингу)

    type = optional(string, "clone")



    ### Для клонирования

    template = optional(number)
    fullness = optional(bool, true)


    ### Для разворачивания с образа (общее)

    iso_file         = optional(string)        ### В формате как в маппинге шабонов lxc local:iso/OPNsense.iso.bz2
    os_type          = optional(string, "l26") ## См. типы снизу файла
    boot_order       = optional(list(string), ["scsi0"])
    disk_file_format = optional(string)       ##qcow2,raw,vmdk
    machine_type     = optional(string, "pc") #pc,q35
    agent            = optional(bool, false)
    bios             = optional(string, "seabios") #seabios,ovmf
    reboot           = optional(bool, true)
    scsi_hardware    = optional(string, "virtio-scsi-pci")
    disk_iothread    = optional(bool, false)


    ### Описание нескольких дисков при необходимости:
    disks = optional(list(object({
      datastore_id = optional(string, "local-lvm")
      interface    = string
      size         = number
      discard      = optional(string, "on")
      file_format  = optional(string, "raw")
      ssd          = optional(bool, true)
      iothread     = optional(bool, true)
    })))


    # Опциональные общие параметры
    cores            = optional(number)
    memory           = optional(number)
    cpu_type         = optional(string)
    network_bridge   = optional(string, "vmbr0")
    network_model    = optional(string, "virtio")
    network_vlan     = optional(number)
    network_firewall = optional(bool, true)
    network_mac      = optional(string)
    disk_placement   = optional(string) ## Default - local-lvm
    disk_size        = optional(number)
    disk_discard     = optional(string, "on")
    disk_ssd         = optional(bool, true)
    disk_interface   = optional(string)
    vm_started       = optional(bool)
  }))
}

### Как описывать LXC
variable "lxcs" {
  type = map(object({
    ### Обязательные параметры
    vmid      = number
    node_name = string

    ### Опциональные параметры
    cores            = optional(number)
    memory           = optional(number)
    disk_size        = optional(number)
    ip               = optional(string, "dhcp") ### Не использовать без крайней необходимости, ломает логику, лучше задавать MAC, с L3 разберется OPNsense
    os               = optional(string, "rocky9")
    disk_placement   = optional(string, "local-lvm")
    swap_size        = optional(number)
    network_name     = optional(string, "eth0")
    network_bridge   = optional(string, "vmbr0")
    network_vlan     = optional(number)
    network_gw       = optional(string)
    network_firewall = optional(bool, true)
    network_mac      = optional(string)
    lxc_started      = optional(bool, true)
    nesting          = optional(bool, true)
    unprivileged     = optional(bool, true)
  }))
}



### Типы операционных систем для разворота с iso
# l24 - Linux Kernel 2.4.
# l26 - Linux Kernel 2.6 - 6.X.
# other - Unspecified OS.
# solaris - OpenIndiania, OpenSolaris og Solaris Kernel.
# w2k - Windows 2000.
# w2k3 - Windows 2003.
# w2k8 - Windows 2008.
# win7 - Windows 7.
# win8 - Windows 8, 2012 or 2012 R2.
# win10 - Windows 10 or 2016.
# win11 - Windows 11
# wvista - Windows Vista.
# wxp - Windows XP.