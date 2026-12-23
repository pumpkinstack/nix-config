{
  ...
}:
{
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.blueman.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;
  programs.zsh.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.polkit.enable = true;
  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };
  services.power-profiles-daemon.enable = true;
  services.thermald.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
