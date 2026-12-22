terraform {
    required_providers {
        proxmox = { source = "bpg/proxmox" }
    }
}

variable "pve_token" { sensitive = true }

provider "proxmox" {
    endpoint    = "https://100.116.30.22:8006"
    api_token   = var.pve_token
    insecure    = true
}

resource "proxmox_virtual_environment_vm" "dns01" {
    name        = "dns01"
    node_name   = "pve"
    clone   { vm_id = 9000 }
    cpu     { cores = 1 }
    memory  { dedicated = 2048 }

    initialization {
        ip_config {
            ipv4 {
                address = "10.10.10.53/24"
                gateway = "10.10.10.1"
            }
        }

        user_account {
            username    = "admin"
            keys        = [file("~/.ssh/id_ed25519.pub")] # OpenTofu file function reads the contents of the local file
        }
    }
}
