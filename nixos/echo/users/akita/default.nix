{
  config,
  homeUsers,
  ...
}:
{
  users = {
    users = {
      akita = {
        uid = 1000;
        isNormalUser = true;
        extraGroups = [
          "networkmanager"
          "video"
          "wheel"
          "podman"
          "plugdev" # For QMK
          # For KMonad
          "input"
          "uinput"
        ];
        hashedPasswordFile = config.sops.secrets."user-passwords/akita".path;
        # Keep the Rex server and its sessions running while logged out.
        linger = true;
      };
    };
  };

  home-manager = {
    users = {
      akita = {
        imports = [
          homeUsers.akita.homeConfiguration
        ];
      };
    };
  };
}
