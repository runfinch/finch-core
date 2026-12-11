# Required Dependencies

## Installation

All required dependencies for the Finch virtual machine are
available via https://www.deps.runfinch.com.

Finch core provides a utility tool ([`deps/install.sh`](../deps/install.sh)) for pulling and verifying the required artifacts for each platform.

### Artifact configuration

To effectively pull and verify dependency artifacts, the tooling
needs several pieces of information. This artifact metadata is
modeled in artifact configuration files. e.g. [`deps/lima-bundles.conf`](../deps/lima-bundles.conf)
models the information required to pull and verify the Lima bundle
needed for running Finch on macOS.

* **ARTIFACT_BASE_URL** - the consistent part or the root of the
URL for pulling the artifact. (Required)
* **AARCH64_ARTIFACT_PATHING** - the specific pathing for the ARM
variant of the artifact. (Optional)
* **AARCH64_ARTIFACT** - the ARM64 artifact file name.
* **AARCH64_512_DIGEST** - the SHA-512 checksum for the artifact.
* **X86_64_ARTIFACT_PATHING** - the specific pathing for the
x86-64 variant of the artifact. (Optional)
* **X86_64_ARTIFACT** - the x86-64 artifact file name.
* **X86_64_512_DIGEST** - the SHA-512 checksum for the artifact.

** Note: not every dependency will require both ARM and x86-64 
architecture support. e.g. Finch on Windows ARM is not currently 
supported so the ARM configuration is not required in
[`deps/rootfs.conf`](../deps/rootfs.conf).

## Updating artifact configuration

Artifact configuration for the Finch on macOS virtual machine image,
Lima bundles, rootfs for Finch on Windows, and
container runtime full archive is updated via the 
[update dependencies](../.github/workflows/update-dependencies.yaml)
GitHub Actions workflow. 

For Finch on macOS virtual machine image, Lima bundles, and Finch on Windows rootfs,
the workflow scans S3 for more up-to-date versions of the required dependency and 
opens a pull request with the configuration updates.

For Finch on macOS and Windows container runtime full archive, the workflow checks
upstream for new upstream nerdctl releases and opens a pull request with the configuration
updates.

## Overriding binaries in the container runtime full archive

[`deps/binary-overrides.conf`](../deps/binary-overrides.conf) replaces binaries from the
nerdctl-full archive with other versions. It is empty by default.
After the archive is extracted to `/usr/local` in the VM, Finch downloads each override,
verifies its SHA-256 digest, and replaces the file (e.g. `bin/runc` replaces
`/usr/local/bin/runc`, and `/usr/bin/runc` if the OS image has one).

`BINARY_OVERRIDES` is a space-separated list of upper case names. Each name takes these variables:

* `<NAME>_OVERRIDE_PATH` - path of the file inside the nerdctl-full archive.
* `<NAME>_OVERRIDE_VERSION` - version of the replacement. For `NERDCTL`, `CONTAINERD`,
`RUNC` and `BUILDKIT`, the e2e tests expect this version instead of the archive's.
* `<NAME>_OVERRIDE_{AARCH64,X86_64}_LOCATION` - download URL per architecture. This is
either the binary itself or a `.tar.gz` containing it.
* `<NAME>_OVERRIDE_{AARCH64,X86_64}_256_DIGEST` - SHA-256 (hex) of the downloaded file
per architecture.
* `<NAME>_OVERRIDE_ARCHIVE_PATH` - (Optional) set this if the URL is a `.tar.gz`. It is the
path of the binary inside that archive, and only that file is extracted. It must be the same
for both architectures.

Example overriding `runc`, which is published as a binary, and `buildkitd`, which is
published in a tarball:

```
BINARY_OVERRIDES=RUNC BUILDKIT

RUNC_OVERRIDE_PATH=bin/runc
RUNC_OVERRIDE_VERSION=1.3.3
RUNC_OVERRIDE_AARCH64_LOCATION=https://github.com/opencontainers/runc/releases/download/v1.3.3/runc.arm64
RUNC_OVERRIDE_AARCH64_256_DIGEST=3c9a8e9e6dafd00db61f4611692447ebab4a56388bae4f82192aed67b66df712
RUNC_OVERRIDE_X86_64_LOCATION=https://github.com/opencontainers/runc/releases/download/v1.3.3/runc.amd64
RUNC_OVERRIDE_X86_64_256_DIGEST=8781ab9f71c12f314d21c8e85f13ca1a82d90cf475aa5131a7b543fcc5487543

BUILDKIT_OVERRIDE_PATH=bin/buildkitd
BUILDKIT_OVERRIDE_ARCHIVE_PATH=bin/buildkitd
BUILDKIT_OVERRIDE_VERSION=0.35.2
BUILDKIT_OVERRIDE_AARCH64_LOCATION=https://github.com/moby/buildkit/releases/download/v0.35.2/buildkit-v0.35.2.linux-arm64.tar.gz
BUILDKIT_OVERRIDE_AARCH64_256_DIGEST=57def7822b3159b49843bcce41adde80f5622d0f28352acd5779a082b6ab9eb1
BUILDKIT_OVERRIDE_X86_64_LOCATION=https://github.com/moby/buildkit/releases/download/v0.35.2/buildkit-v0.35.2.linux-amd64.tar.gz
BUILDKIT_OVERRIDE_X86_64_256_DIGEST=4c4f173e211d644cc02b04f6af5701d570888edcc28509e2b2835fa1cff49b67
```
