{ config, ... }:

{
  xdg = {
    enable = true;

    userDirs =
      let
        home = config.home.homeDirectory;
      in
      {
        enable = true;
        createDirectories = true;
        setSessionVariables = true;

        desktop = null;
        documents = "${home}/Documents";
        download = "${home}/Downloads";
        pictures = "${home}/Pictures";
        music = "${home}/Music";
        videos = "${home}/Videos";

        publicShare = null;
        templates = null;
      };

    mimeApps =
      let
        nautilus = [ "org.gnome.Nautilus.desktop" ];
        mpv = [ "umpv.desktop" ];
        zathura = [ "org.pwmt.zathura.desktop" ];
        codium = [ "codium.desktop" ];
        loupe = [ "org.gnome.Loupe.desktop" ];
        gnome-editor = [ "org.gnome.TextEditor.desktop" ];

        videoTypes = [
          "video/x-matroska"
          "video/quicktime"
          "video/mp4"
          "video/webm"
          "video/x-msvideo"
          "video/mpeg"
          "video/ogg"
        ];

        audioTypes = [
          "audio/mpeg"
          "audio/flac"
          "audio/ogg"
          "audio/x-wav"
          "audio/mp4"
          "audio/x-opus+ogg"
        ];

        archiveTypes = [
          "application/zip"
          "application/x-zip-compressed"
          "application/x-tar"
          "application/x-compressed-tar" # .tar.gz / .tgz
          "application/x-bzip-compressed-tar" # .tar.bz2
          "application/x-xz-compressed-tar" # .tar.xz
          "application/x-zstd-compressed-tar" # .tar.zst
          "application/x-lzma-compressed-tar"
          "application/gzip"
          "application/x-gzip"
          "application/x-bzip2"
          "application/x-xz"
          "application/zstd"
          "application/x-7z-compressed"
          "application/vnd.rar"
          "application/x-rar"
          "application/x-rar-compressed"
        ];

        mkAssociations =
          app: types:
          builtins.listToAttrs (
            map (t: {
              name = t;
              value = app;
            }) types
          );

        mediaAssociations = mkAssociations mpv (videoTypes ++ audioTypes);
        archiveAssociations = mkAssociations nautilus archiveTypes;

        associations =
          mediaAssociations
          // archiveAssociations
          // {
            "inode/directory" = nautilus;
            "application/pdf" = zathura;
            "image/png" = loupe;
            "image/jpeg" = loupe;
            "image/webp" = loupe;
            "application/json" = codium;
            "text/x-python" = codium;
            "text/css" = codium;
            "text/plain" = gnome-editor;
            "text/x-csrc" = codium;
          };
      in
      {
        enable = true;
        associations.added = associations;
        defaultApplications = associations;
      };
  };
}
