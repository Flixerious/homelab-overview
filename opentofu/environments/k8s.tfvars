k8s_cluster = {
  vmid_start     = 800
  vlan_id        = 20
  disk_placement = "local-lvm"

  control_planes = {
    "k8s-cp-01" = { vmid = 801, node_name = "pve-02", mac = "32:4C:69:85:9C:61" }
    "k8s-cp-02" = { vmid = 802, node_name = "pve-03", disk_size = 32, mac = "C2:F6:80:CD:BA:39" }
    "k8s-cp-03" = { vmid = 803, node_name = "pve-04", mac = "96:62:FE:1F:D4:D8", memory = 6144 }
  }

  workers = {
    "k8s-worker-01" = { vmid = 901, node_name = "pve-02", mac = "A2:83:32:7C:BC:78", cores = 6 }
    "k8s-worker-02" = { vmid = 902, node_name = "pve-03", disk_size = 32, mac = "A2:52:44:7B:68:72" }
    "k8s-worker-03" = { vmid = 903, node_name = "pve-04", mac = "5E:C6:91:48:42:A6" }
  }
}