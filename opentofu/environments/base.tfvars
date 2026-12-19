### ВМ

vms = {
  "OPNSense" = {
    vmid           = 100
    node_name      = "pve-01"
    type           = "iso"
    cores          = 2
    cpu_type       = "host"
    memory         = 4096
    os_type        = "other"
    disk_size      = 20
    disk_interface = "sata0"
    network_mac    = "BC:24:11:4D:77:71"
  },

  "gitlab" = {
    vmid           = 2002
    node_name      = "pve-02"
    type           = "iso"
    cores          = 2
    cpu_type       = "host"
    memory         = 6192
    agent          = true
    disk_size      = 50
    disk_interface = "scsi0"
    network_mac    = "BC:24:11:6A:09:B3"
  }

  "gl-docker-runner" = {
    vmid           = 2003
    node_name      = "pve-02"
    type           = "iso"
    cores          = 4
    cpu_type       = "host"
    memory         = 8192
    disk_size      = 60
    disk_interface = "scsi0"
    network_mac    = "BC:24:11:B8:F5:89"
  }

  "nextcloud" = {
    vmid           = 2004
    node_name      = "pve-02"
    type           = "iso"
    cores          = 2
    cpu_type       = "host"
    memory         = 4096
    disk_interface = "scsi0"
    network_mac    = "BC:24:11:03:00:A6"
    network_vlan   = 20
  }


  "pbs" = {
    vmid           = 4001
    node_name      = "pve-04"
    type           = "iso"
    cores          = 2
    cpu_type       = "host"
    memory         = 6144
    network_bridge = "vmbr0"
    network_model  = "virtio"
    network_mac    = "F2:35:94:E0:9C:BB"
    network_vlan   = 10
    iso_file       = "local:iso/proxmox-backup-server_4.2-1.iso"

    disks = [
      {
        datastore_id = "local-lvm"
        interface    = "scsi0"
        size         = 16
      },
      {
        datastore_id = "pbs-storage"
        interface    = "scsi1"
        size         = 200
      }
    ]
  }


  "nfs-share" = {
    vmid           = 4002
    node_name      = "pve-04"
    type           = "iso"
    cores          = 1
    cpu_type       = "host"
    memory         = 1024
    network_bridge = "vmbr0"
    network_model  = "virtio"
    network_mac    = "4A:2C:32:90:DF:8E"
    network_vlan   = 20
    iso_file       = "local:iso/alpine-virt-3.24.2-x86_64.iso"

    disks = [
      {
        datastore_id = "local-lvm"
        interface    = "scsi0"
        size         = 10
      },
      {
        datastore_id = "k8s-nfs-storage"
        interface    = "scsi1"
        size         = 150
      }
    ]
  }


  "postgres" = {
    vmid         = 2001
    node_name    = "pve-02"
    cores        = 4
    memory       = 6192
    network_vlan = 20
    network_mac  = "EA:A4:86:53:85:1E"
    disk_size    = 60
  }
}




### LXC

lxcs = {

  "obsidian" = {
    vmid           = 3003
    node_name      = "pve-03"
    memory         = 2096
    cores          = 2
    network_mac    = "86:91:29:4E:56:16"
    network_bridge = "vmbr0"
    ip             = "dhcp"
    os             = "ubuntu26"
    disk_size      = "10"
    network_vlan   = 20

  },

  "s3" = {
    vmid           = 5001
    node_name      = "pve-05"
    memory         = 2096
    cores          = 2
    network_mac    = "BC:24:11:73:C3:F7"
    network_bridge = "vmbr0"
    ip             = "dhcp"
    os             = "debian13"
    disk_size      = "65"
    network_vlan   = 10

  },

  "pihole" = {
    vmid           = 1001
    node_name      = "pve-01"
    memory         = 512
    cores          = 1
    network_mac    = "BC:24:11:88:91:C5"
    network_bridge = "vmbr0"
    os             = "debian13"
    disk_size      = "8"
    ip             = "192.168.10.2/24"
    network_gw     = "192.168.10.1"
    network_vlan   = 10

  },

  "local-proxy" = {
    vmid           = 1002
    node_name      = "pve-01"
    memory         = 512
    cores          = 2
    network_mac    = "BC:24:11:3B:79:7F"
    network_bridge = "vmbr0"
    ip             = "dhcp"
    os             = "debian13"
    disk_size      = "8"
    network_vlan   = 10

  },

  "edge-proxy" = {
    vmid           = 1003
    node_name      = "pve-01"
    memory         = 512
    cores          = 2
    network_mac    = "BC:24:11:AE:75:29"
    network_bridge = "vmbr0"
    ip             = "dhcp"
    os             = "debian13"
    disk_size      = "8"
    network_vlan   = 20

  },

  "ntfy" = {
    vmid           = 1004
    node_name      = "pve-01"
    memory         = 1024
    cores          = 1
    network_mac    = "BA:69:40:2F:E4:62"
    network_bridge = "vmbr0"
    ip             = "192.168.20.70/24"
    network_gw     = "192.168.20.1"
    os             = "debian13"
    disk_size      = "8"
    network_vlan   = 20

  },

  "petrov" = {
    vmid           = 3005
    node_name      = "pve-03"
    memory         = 8192
    cores          = 4
    network_mac    = "F2:96:C3:B7:47:62"
    network_bridge = "vmbr0"
    ip             = "192.168.20.90/24"
    network_gw     = "192.168.20.1"
    os             = "debian13"
    disk_size      = "25"
    network_vlan   = 20
  }
}