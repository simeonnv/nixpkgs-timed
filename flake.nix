{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/7687e73ff4391c39d61e37f5628756e47bfb0cdf";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/89db5ee865dba0736efc680a51a726e7fb4152d7";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/93a9ed0a866099a230ed5146a5bb7d16fd5c9b14";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/6dadaf4375be35033e1c84395adbd53ff5fded96";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/e2ccecbf30866802b1db536246e0939eccbd7bfb";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
