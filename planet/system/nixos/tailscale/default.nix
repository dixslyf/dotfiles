{
  config,
  lib,
  ...
}:
{
  options =
    let
      inherit (lib) mkEnableOption;
    in
    {
      planet.tailscale = {
        enable = mkEnableOption "planet tailscale";
      };
    };

  config =
    let
      cfg = config.planet.tailscale;
      inherit (lib) mkIf;
    in
    mkIf cfg.enable {
      services.tailscale = {
        enable = true;
        # Open the WireGuard port so that peers can connect directly instead of via DERP relays.
        openFirewall = true;
      };

      planet.persistence = {
        # Holds the node key and login state. Without it, the device has to
        # re-authenticate and shows up as a new machine on every boot.
        directories = [ "/var/lib/tailscale" ];
      };
    };
}
