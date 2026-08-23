# nix_system

Home Manager flake for `/home/greed` on Linux. Nix is a secondary package
manager here; system services belong to the distro, not this repo.

## Layout

- `flake.nix` — `homeConfigurations.greed`, nixos-unstable + home-manager
- `home/default.nix` — username, home directory, `stateVersion`
- `home/nix.nix` — `nh`, nix tooling
- `home/shell.nix` — fish integration (fzf, eza, direnv), zoxide, carapace
- `home/dev.nix` — mise, jujutsu/jjui, LSPs and formatters
- `home/cli.nix` — general CLI tools
- `home/containers.nix` — rootless podman, user API socket, fish env pins

## Apply

```bash
XDG_RUNTIME_DIR=/run/user/$(id -u) nh home switch
```

`nh` reads `homeFlake` from `home/nix.nix`. On a machine without a profile yet:

```bash
nix run github:nix-community/home-manager -- switch --flake .#greed
```

## Update

```bash
nix flake update
nh home switch
```
