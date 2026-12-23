{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "heroic-beta";
  version = "3.0.0-beta.3";

  src = fetchurl {
    url = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/download/v${version}/Heroic-${version}-linux-x86_64.AppImage";
    hash = "sha256-wnDoZfJp1DZCmvxOSdrZCe68BIxzPbGZHaikChVZHCE=";
  };

  extracted = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs = pkgs: [
    pkgs.umu-launcher
    pkgs.python3
  ];

  extraInstallCommands = ''
    install -Dm644 ${extracted}/*.desktop -t $out/share/applications
    sed -i 's|^Exec=.*|Exec=${pname} %u|' $out/share/applications/*.desktop
    cp -r ${extracted}/usr/share/icons $out/share/ 2>/dev/null || true
  '';

  meta = {
    description = "Heroic Games Launcher 3.0 beta (upstream AppImage)";
    homepage = "https://heroicgameslauncher.com/";
    license = lib.licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    mainProgram = "heroic-beta";
  };
}