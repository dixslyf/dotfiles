{
  pkgs,
  ...
}:

{
  # Expose the NCT6799 Super I/O chip so `sensors` can read fan speeds.
  # Fan curves themselves are set in the BIOS (Q-Fan Control).
  boot.kernelModules = [ "nct6775" ];
  environment.systemPackages = [ pkgs.lm_sensors ];
}
