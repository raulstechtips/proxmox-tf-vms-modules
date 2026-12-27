# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

- Dependency updates
  - Upgrade `proxmox` from `3.0.1-rc3` to `3.0.1-rc9`.
  - Upgrade `terraform` from `1.11.0` to `v1.17.3`.

### Fixed

## [1.1.0] - 2026-12-01

### Added

- Add the optional `discard` input to `base-vm`, default `true`, passed to `disks.virtio.virtio0.disk.discard`. The guest can then return unused disk blocks to thin-provisioned storage with TRIM. Every caller that moves to this release gets discard on its virtio0 disk unless it sets `discard = false`. If Proxmox shows the disk change as pending, a full shutdown and start activates it ([DEVSECOPS-217](https://raulstechtips.atlassian.net/browse/DEVSECOPS-217))
- Add the optional `storage` input to `base-vm`, default `local-lvm`. It is the Proxmox storage ID for the virtio0 disk and the cloud-init drive, which were fixed to `local-lvm` before. Callers that do not set it keep `local-lvm`, so their plan does not change for storage ([DEVSECOPS-78](https://raulstechtips.atlassian.net/browse/DEVSECOPS-78))
- Add the optional `bridge` input to `base-vm`, default `vmbr0`. It is the Proxmox bridge or SDN VNet name for the VM network card, which was fixed to `vmbr0` before. Callers that do not set it keep `vmbr0`, so their plan does not change for the bridge ([DEVSECOPS-78](https://raulstechtips.atlassian.net/browse/DEVSECOPS-78))

## [1.0.0] - 2026-11-28

### Added

- Add the `base-vm` module. It makes one Proxmox VM as a full clone of a template, set up by cloud-init, with the `telmate/proxmox` provider pinned to `3.0.1-rc3`. Its code is the same as in the earlier tag `base-vm/v1.0.0`
- Release the whole repository by hand with the Jenkins `releaseConfigurablePipeline()`. A release is the tag `X.Y.Z` and the released `CHANGELOG.md`. Callers pin `//modules/<name>?ref=X.Y.Z` ([DEVSECOPS-219](https://raulstechtips.atlassian.net/browse/DEVSECOPS-219))

### Changed

- Remove the GitHub Actions `tag` job (a tag on each merge) and `version-check` job, and the `modules/base-vm/VERSION` file. GitHub Actions still runs `detect` and `checks` on pull requests and on `main` ([DEVSECOPS-219](https://raulstechtips.atlassian.net/browse/DEVSECOPS-219))

[Unreleased]: https://github.com/raulstechtips/proxmox-tf-vms-modules/compare/1.1.0...HEAD
[1.1.0]: https://github.com/raulstechtips/proxmox-tf-vms-modules/compare/1.0.0...1.1.0
[1.0.0]: https://github.com/raulstechtips/proxmox-tf-vms-modules/releases/tag/1.0.0
