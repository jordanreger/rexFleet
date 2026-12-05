{ ... }:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.openssh.enable = true;

  services.tailscale.enable = true;
  services.rex.enable = true;
  services.rex.tailscaleServe.enable = true;

  users.users.jordan = {
    isNormalUser = true;
    extraGroups = [ "wheel" "rex" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN8bSrgKYwhPnPZrp1n2tQMTjyugM8qBCjUIgn0zVpTX"
    ];
  };
}
