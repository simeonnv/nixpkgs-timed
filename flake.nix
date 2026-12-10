{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/9215894a320ddc5c43b6bae70a5aee66b7fe061a";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/9166c1c574e359658c018c4a8a852ded7e553a18";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/9166c1c574e359658c018c4a8a852ded7e553a18";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/0239e8531fa85b5e6c75eb4bac462c20a9aae230";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/619c39f6eac5d1ed6b8f073a9414baf7034b2356";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/4fe25e12eb9f4c744966dd3de5a05246cf098601";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/8edc0c72e3a38faf5434e40d1f19431125fe4b30";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
