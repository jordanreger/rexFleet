{ config, lib, pkgs, rex, ... }:
let
  rexPkg = rex.packages.${pkgs.stdenv.hostPlatform.system}.default;
in
{
  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
  };

  networking.useDHCP = lib.mkDefault true;

  services.openssh.enable = true;
  services.qemuGuest.enable = true;

  users.users.jordan = {
    isNormalUser = true;
    linger = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN8bSrgKYwhPnPZrp1n2tQMTjyugM8qBCjUIgn0zVpTX"
    ];
  };
  security.sudo.wheelNeedsPassword = false;

  environment.systemPackages = [ rexPkg ];

  environment.interactiveShellInit = ''
    if [ -n "$REX_BIN_DIR" ]; then
      export PATH="$REX_BIN_DIR:$PATH"
    fi
  '';

  systemd.user.services.rex = {
    description = "Personal Rex Server";
    after = [ "network-online.target" ];
    wantedBy = [ "default.target" ];
    serviceConfig = {
      ExecStart = lib.concatStringsSep " " [
        "${rexPkg}/bin/rex server run"
        "--tailscale"
        "--tailscale-hostname ${config.networking.hostName}"
        "--tailscale-auth-key-file /etc/rex/tailscale-authkey"
      ];
      Restart = "on-failure";
      RestartSec = 5;
    };
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.11";
}
