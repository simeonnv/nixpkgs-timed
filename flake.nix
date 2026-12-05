{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/7687e73ff4391c39d61e37f5628756e47bfb0cdf";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/332be32d7d0c4a8958a51915e145e99171b16107";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/680275f0bb6afce84fbac3e75fc47c5f2272400b";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/13e53762c5afaf384d4614e94527a9ccfafe41d0";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/aa48d347080940b8a2b8d2f48228674e280a3514";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
