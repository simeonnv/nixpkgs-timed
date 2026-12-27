{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/c6886d43ba48ee635b6fdd0959ce725b4d72efd2";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/c6886d43ba48ee635b6fdd0959ce725b4d72efd2";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/5845f98838c97f955775009bea141c8e442b692c";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/619c39f6eac5d1ed6b8f073a9414baf7034b2356";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/58deea654ec5dd0644f31c840a07c29fa0592528";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
