{ inputs, ... }:
{
  imports = [
    inputs.nixcord.homeModules.nixcord
    ./plugins.nix
  ];

  programs.nixcord = {
    enable = true;

    discord.electron = {
      enable = true;
      clientMod = "equicord";

      commandLineArgs = [
        "--enable-features=VaapiVideoDecoder,MiddleClickAutoscroll"
        "--ozone-platform-hint=auto"
        "--enable-wayland-ime"
      ];

      settings = {
        SKIP_HOST_UPDATE = true;
      };
    };

    vesktop.enable = false;

    # Theming
    config = {
      useQuickCss = true;
      enabledThemes = [ "discord-material.css" ];
      frameless = true;
      transparent = false;
      disableMinSize = true;
    };
  };
}
