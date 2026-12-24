![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/doctl-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/doctl-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/doctl-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/doctl-debian)

<h1>
   <p align="center">
     <a href="https://www.digitalocean.com/"><img src="https://github.com/dariogriffo/doctl-debian/blob/main/doctl-logo.svg" alt="DigitalOcean Logo" width="260" style="margin-right: 20px"></a>
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/doctl-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104" style="margin-left: 20px"></a>
     <br>doctl for Debian
   </p>
</h1>
<p align="center">
 doctl is the official DigitalOcean command-line interface: create and manage Droplets, Kubernetes clusters, apps, databases and networking from your terminal.
</p>

# doctl for Debian

This repository contains build scripts to produce the _unofficial_ Debian packages
(.deb) for [doctl](https://github.com/digitalocean/doctl/) hosted at [deb.griffo.io](https://deb.griffo.io)

Currently supported distros are:
- Debian Bookworm (v12), Trixie (v13), Forky (v14), Sid
- Ubuntu Jammy (22.04), Noble (24.04), Questing (25.10), Resolute (26.04), Stonking (26.10)

Supported architectures (every Linux build upstream publishes):
- amd64 (x86_64), arm64 (aarch64), i386 (32-bit x86)

Every one is upstream's statically linked Go binary, so it runs on every
suite; its only dependency is `ca-certificates`, for the TLS connections to
DigitalOcean's API. Which architectures each suite actually carries is up to
the distribution (Ubuntu has no i386 packages on the mirror). Upstream
publishes no armel, armhf, ppc64el, riscv64 or s390x builds.

One package per architecture is built and shared by every suite
(`doctl_<version>-<build>~griffo_<arch>.deb`). Downloads are verified against
upstream's `doctl-<version>-checksums.sha256`. Bash, zsh and fish completions
are generated with `doctl completion`.

Optional tools doctl uses when present: `xdg-utils` to open the browser for
`doctl auth init`, `openssh-client` for `doctl compute ssh`, and Docker for
`doctl registry login`. `doctl kubernetes cluster kubeconfig save` writes
credentials for `kubectl`, which you install separately.

### Updates come through apt

doctl has no self-updater. A bare `doctl` (the welcome screen) asks GitHub at
most once a day whether a newer release exists and prints a notice, and
`doctl version` does the same lookup; neither changes anything. Set
`DOCTL_NO_UPDATE_CHECK=1` to skip the daily lookup. `doctl serverless install`
downloads DigitalOcean's serverless plugin into your own config directory
(`~/.config/doctl/sandbox`); that plugin is not part of this package.

This is an unofficial community project to provide a package that's easy to
install on Debian. If you're looking for the doctl source code, see
[doctl](https://github.com/digitalocean/doctl/).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-doctl-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-doctl-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/doctl-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y doctl
```

### Manual Installation

1. Download the .deb package for your architecture from
   the [Releases](https://github.com/dariogriffo/doctl-debian/releases) page.
2. Install the downloaded .deb package.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

### Build for single architecture
```sh
./build.sh <doctl_version> <build_version> <architecture>
# Example: ./build.sh 2.20.0 1 arm64
```

### Build for all architectures
```sh
./build.sh <doctl_version> <build_version> all
# Example: ./build.sh 2.20.0 1 all
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates
- [x] Multi-architecture support (amd64, arm64, i386)

## Disclaimer

- This repo is not open for issues related to doctl. This repo is only for _unofficial_ Debian packaging.
