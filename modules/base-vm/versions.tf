# The provider version is pinned exactly, not with a range.
#
# A caller pins this module with ?ref=X.Y.Z. That pin must decide
# everything the module produces, and the provider version is part of that.
# A range would let a new provider release change an existing VM without a
# new release. To move the provider, change this file and make a new release.
terraform {
  required_version = ">= 1.11"

  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "3.0.1-rc3"
    }
  }
}
