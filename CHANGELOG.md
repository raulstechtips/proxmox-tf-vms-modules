# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

### Fixed

## [1.0.0] - 2026-11-28

### Added

- Add the `base-vm` module. It makes one Proxmox VM as a full clone of a template, set up by cloud-init, with the `telmate/proxmox` provider pinned to `3.0.1-rc3`. Its code is the same as in the earlier tag `base-vm/v1.0.0`
- Release the whole repository by hand with the Jenkins `releaseConfigurablePipeline()`. A release is the tag `X.Y.Z` and the released `CHANGELOG.md`. Callers pin `//modules/<name>?ref=X.Y.Z` ([DEVSECOPS-219](https://raulstechtips.atlassian.net/browse/DEVSECOPS-219))

### Changed

- Remove the GitHub Actions `tag` job (a tag on each merge) and `version-check` job, and the `modules/base-vm/VERSION` file. GitHub Actions still runs `detect` and `checks` on pull requests and on `main` ([DEVSECOPS-219](https://raulstechtips.atlassian.net/browse/DEVSECOPS-219))

[Unreleased]: https://github.com/raulstechtips/proxmox-tf-vms-modules/compare/1.0.0...HEAD
[1.0.0]: https://github.com/raulstechtips/proxmox-tf-vms-modules/releases/tag/1.0.0
