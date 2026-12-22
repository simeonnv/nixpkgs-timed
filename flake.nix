{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/1e69be93f90631933f1b6cb823bc985c152d2575";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/082643466abda56ec087bdb1279e1e1777d9c5ca";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/5845f98838c97f955775009bea141c8e442b692c";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/9166c1c574e359658c018c4a8a852ded7e553a18";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/93a9ed0a866099a230ed5146a5bb7d16fd5c9b14";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/5adc50831c259f87faeb09ddf930d43597197473";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
