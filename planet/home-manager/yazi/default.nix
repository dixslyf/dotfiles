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
      planet.yazi = {
        enable = mkEnableOption "planet yazi";
      };
    };

  config =
    let
      cfg = config.planet.yazi;
      inherit (lib) mkIf;
    in
    mkIf cfg.enable {
      programs.yazi = {
        enable = true;
        # Shell integrations are set to true by default, so no need to enable them
        shellWrapperName = "y";
      };
    };
}
