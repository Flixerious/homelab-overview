
locals {

  default_template_by_node = {
    pve-01 = 9001
    pve-02 = 9002
    pve-03 = 9003
    pve-04 = 9004
    pve-05 = 9005
  }



  os_templates = {
    rocky9 = {
      template = "local:vztmpl/rockylinux-9-default_20240912_amd64.tar.xz"
      type     = "centos"
    }
    ubuntu26 = {
      template = "local:vztmpl/ubuntu-26.04-standard_26.04-1_amd64.tar.zst"
      type     = "ubuntu"
    }
    debian13 = {
      template = "local:vztmpl/debian-13-standard_13.1-2_amd64.tar.zst"
      type     = "debian"
    }
  }
}