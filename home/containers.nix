{ pkgs, ... }:
{
  # home-manager's podman module writes ~/.config/containers/{policy,registries}.json
  # and installs the package, but ships no rootless API socket/service.
  services.podman = {
    enable = true;
    # No quadlet containers here, so skip the default weekly image auto-update timer.
    autoUpdate.enable = false;
    settings = {
      policy = {
        default = [
          { type = "insecureAcceptAnything"; }
        ];
        transports = {
          "docker-daemon" = {
            "" = [
              { type = "insecureAcceptAnything"; }
            ];
          };
        };
      };
      registries.search = [ "docker.io" ];
    };
  };

  home.packages = with pkgs; [
    buildah
    skopeo
    docker-compose
  ];

  # Rootless Podman API socket, so Docker-API tools (docker-compose,
  # Arcane, lazydocker, ...) can drive Podman unchanged. %t == XDG_RUNTIME_DIR.
  systemd.user.sockets.podman = {
    Unit = {
      Description = "Podman API Socket";
      Documentation = [ "man:podman-system-service(1)" ];
    };
    Socket = {
      ListenStream = "%t/podman/podman.sock";
      SocketMode = "0660";
    };
    Install.WantedBy = [ "sockets.target" ];
  };

  systemd.user.services.podman = {
    Unit = {
      Description = "Podman API Service";
      Requires = [ "podman.socket" ];
      After = [ "podman.socket" ];
      Documentation = [ "man:podman-system-service(1)" ];
    };
    Service = {
      Type = "exec";
      ExecStart = "${pkgs.podman}/bin/podman system service --time=0";
      KillMode = "mixed";
    };
    Install.WantedBy = [ "default.target" ];
  };

  # fish is not managed by home-manager here, so inject the env via conf.d.
  # Do not trust $XDG_RUNTIME_DIR: some launchers (e.g. OpenCode, zellij panes)
  # export it as /tmp, which breaks every tool that derives a path from it --
  # e.g. `podman compose` builds its provider socket as
  # unix://$XDG_RUNTIME_DIR/podman/podman.sock when DOCKER_HOST is unset.
  home.file.".config/fish/conf.d/podman.fish".text = ''
    # Managed by home-manager: nix_system/home/containers.nix
    set -gx XDG_RUNTIME_DIR "/run/user/"(id -u)
    set -gx DOCKER_HOST "unix:///run/user/"(id -u)"/podman/podman.sock"
  '';
}
