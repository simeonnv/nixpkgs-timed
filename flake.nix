{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/898d20eb25585b8c1943adfe41b3da52a14f4575";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/72a34294124e3cd4456561593ca31c92dfe2faa2";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/5845f98838c97f955775009bea141c8e442b692c";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/aa994752b26810444f71141fd14eb427c0748824";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/9215894a320ddc5c43b6bae70a5aee66b7fe061a";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/1c872b8c508bbbfebc1b0b74777ff391ce0a574c";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/f20cd90e28fe0403873f473b29e42662cd86e8c4";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
