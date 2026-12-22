{
  localFlakeInputs,
  ...
}:

{
  osConfig,
  config,
  lib,
  ...
}:
{
  imports = [ localFlakeInputs.rex.homeManagerModules.default ];

  options =
    let
      inherit (lib) mkEnableOption mkOption types;
    in
    {
      planet.rex = {
        enable = mkEnableOption "planet rex";
        server = {
          enable = mkEnableOption "the personal Rex server";
          tailscale = {
            enable = mkEnableOption "remote access to the Rex server through its own Tailscale node";
            hostname = mkOption {
              type = types.str;
              default = "rex-${osConfig.networking.hostName or "home"}";
              description = ''
                The machine name of the Rex server's node on the tailnet.
                Changing it creates a new node that must be enrolled again.
              '';
            };
          };
        };
      };
    };

  config =
    let
      cfg = config.planet.rex;
      inherit (lib) mkIf mkMerge;
    in
    mkIf cfg.enable (mkMerge [
      {
        programs.rex.enable = true;
      }
      (mkIf cfg.server.enable {
        services.rex = {
          enable = true;
          tailscale = mkIf cfg.server.tailscale.enable {
            enable = true;
            inherit (cfg.server.tailscale) hostname;
          };
        };

        planet.persistence = {
          # Holds saved sessions and the Tailscale node's identity.
          directories = [ ".local/state/rex" ];
        };
      })
      (mkIf (cfg.server.enable && config.planet.persistence.enable) {
        # Otherwise, the server can start before the persistent directory is mounted
        # and write its state to the ephemeral directory underneath.
        systemd.user.services.rex.Unit.RequiresMountsFor = [
          "${config.home.homeDirectory}/.local/state/rex"
        ];
      })
    ]);
}
