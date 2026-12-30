{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/c6886d43ba48ee635b6fdd0959ce725b4d72efd2";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/082643466abda56ec087bdb1279e1e1777d9c5ca";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/d9479961b0aad699cf4ab2f6b5b4d8751dabeaea";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/885ba4d038f10c3d17d7a92e8c3cc185b99c9158";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
