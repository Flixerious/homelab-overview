terraform {
  required_version = ">= 1.10"

  backend "s3" {
    bucket = "tofu-state"
    key    = "infrastructure/k8s-cluster.tfstate"
    region = "homelab"


    endpoints = {

      s3 = "http://192.168.10.33:3900"

    }
    # 

    skip_credentials_validation = true
    skip_region_validation      = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
    use_path_style              = true
    use_lockfile                = true
  }
}
