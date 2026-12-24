<div align="center">

# doctl

**The official command-line interface for the DigitalOcean API.**

![GitHub Release](https://img.shields.io/github/v/release/digitalocean/doctl?display_name=tag)
![GitHub License](https://img.shields.io/github/license/digitalocean/doctl)

</div>

## About

doctl is DigitalOcean's official CLI. It creates, configures and destroys
Droplets, Kubernetes clusters, App Platform apps, managed databases, load
balancers, firewalls, volumes, container registries, domains and DNS records,
and covers most of what the control panel can do.

Run `doctl auth init` to sign in (with an API token, or in the browser if
`xdg-open` is available), then `doctl help` for the command reference.
Bash, zsh and fish completions are included.

A few commands use other tools when present: `doctl compute ssh` runs `ssh`
(`openssh-client`), `doctl registry login` configures Docker, and
`doctl kubernetes cluster kubeconfig save` writes credentials for `kubectl`.
`doctl serverless install` downloads its serverless plugin into your own
config directory.

## Updates

Updates come through apt. doctl has no self-updater: a bare `doctl` asks
GitHub at most once a day whether a newer release exists and prints a notice.
Set `DOCTL_NO_UPDATE_CHECK=1` in your environment to skip that lookup.

**[Read the documentation](https://docs.digitalocean.com/reference/doctl/)**
