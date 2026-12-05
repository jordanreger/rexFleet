{ config, lib, pkgs, ... }:
{
  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
  };

  networking.useDHCP = lib.mkDefault true;

  services.openssh.enable = true;
  services.qemuGuest.enable = true;

  services.rex = {
    enable = true;
    tailscale = {
      enable = true;
      hostname = config.networking.hostName;
      authKeyFile = "/etc/rex/tailscale-authkey";
    };
  };
  users.users.rex.shell = lib.mkForce pkgs.bashInteractive;

  users.users.jordan = {
    isNormalUser = true;
    extraGroups = [ "wheel" "rex" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN8bSrgKYwhPnPZrp1n2tQMTjyugM8qBCjUIgn0zVpTX"
    ];
  };
  security.sudo.wheelNeedsPassword = false;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "26.11";
}
