terraform {
  required_version = ">= 1.10"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">=0.111.0"
    }
  }
}


provider "proxmox" {

  endpoint  = var.proxmox_cluster_endpoint
  api_token = var.proxmox_api_token
  insecure  = true

}