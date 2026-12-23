final: prev: {
  colorice = final.callPackage ../overlays/colorice.nix { };
  photocraft = final.callPackage ../overlays/photocraft.nix { };
  heroic-beta = final.callPackage ../overlays/heroic-beta.nix { };
}