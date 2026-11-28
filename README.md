# proxmox-tf-vms-modules

Terraform modules for VMs on Proxmox. This repository is public and holds
**no state, no backend, no provider block and no secret**.

The live configuration that calls these modules is private and lives in
`proxmox-tf-vms-config`.

## Layout

```
Jenkinsfile        the release job, releaseConfigurablePipeline()
CHANGELOG.md       the changes of each release
modules/
  base-vm/
    versions.tf    required_version and required_providers
    variables.tf   inputs
    main.tf        the resource
    outputs.tf     outputs
    README.md
```

One folder is one module.

## Versions and releases

The repository has one version, `X.Y.Z`. A release tags the whole repository,
so one release can hold changes to more than one module. A caller selects a
module by its path and a release by its tag: `//modules/base-vm?ref=1.0.0`.

`CHANGELOG.md` records each change and the reason for it. Add your entry under
`## [Unreleased]` in the same pull request as the change, in `### Added`,
`### Changed` or `### Fixed`.

To make a release:

1. Make sure `CHANGELOG.md` has at least one `- ` entry under `## [Unreleased]`.
2. In Jenkins, open the `main` job of this repository.
3. Click **Build with Parameters**.
4. Set `RELEASE_VERSION` to the new version, for example `1.1.0`. It must be
   higher than the latest `X.Y.Z` tag.
5. Start the build.

The job moves the `[Unreleased]` entries under `## [X.Y.Z] - <date>`, commits
`release: X.Y.Z` to `main`, and pushes the tag `X.Y.Z`. Push and pull request
builds of the job do nothing.

**A tag never moves and never gets deleted.** A live VM pins a tag. If a tag
moved, a VM would change although nobody touched it. To change a module, make a
new release.

The older tags in the form `<module>/vX.Y.Z`, for example `base-vm/v1.0.0`, stay
for the callers that still pin them. No new tag of that form is made.

## How to use a module

```hcl
module "vm" {
  source = "git::https://github.com/raulstechtips/proxmox-tf-vms-modules.git//modules/base-vm?ref=1.0.0"

  env         = "dev"
  name        = "ansible-builder"
  agent       = "1"
  target_node = var.target_node
  clone       = "dev-base-template-1"
  cores       = 1
  memory      = 2048
  size        = "20G"
  ipconfig0   = var.ipconfig0
  ciuser      = var.ciuser
}
```

The caller supplies the `provider "proxmox"` block, the `backend` block and the
credentials. The module supplies only the resource.

> The `?ref=` pin is the only thing that holds a module version. A
> `.terraform.lock.hcl` file locks providers, not modules.

## Pipelines

Runners are GitHub-hosted. This repository is public, so a self-hosted runner
is not available to it.

The checks run in GitHub Actions. The release runs in Jenkins (see
[Versions and releases](#versions-and-releases)).

### Pull request into `main`

```
detect  ->  checks
```

| Job | Does | Fails when |
| --- | --- | --- |
| `detect` | Lists the module folders that changed | Nothing under `modules/` changed, or a module folder was deleted |
| `checks` | `terraform fmt -check`, `init -backend=false`, `validate` for each changed module | Bad format, invalid HCL, a committed lock file, or a `backend`/`provider` block |

### Push to `main`

```
detect  ->  checks
```

The same jobs as for a pull request. Nothing is tagged.

## Rules

1. A module never holds a `backend` block or a `provider` block. The caller
   holds both.
2. A module never commits `.terraform.lock.hcl`. The caller's lock file decides
   the provider version for a real plan.
3. `versions.tf` pins the provider version exactly. A `?ref=` pin must decide
   everything the module produces, and the provider is part of that.
4. Any change inside a module folder needs a `CHANGELOG.md` entry, a README
   change included. The tag is a picture of the whole repository.
