{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/5845f98838c97f955775009bea141c8e442b692c";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/aa994752b26810444f71141fd14eb427c0748824";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/9215894a320ddc5c43b6bae70a5aee66b7fe061a";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/81aaf405385a4a2b475fa9983647adf5e057f87b";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/9166c1c574e359658c018c4a8a852ded7e553a18";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/d9479961b0aad699cf4ab2f6b5b4d8751dabeaea";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/2074cc672349f14240fb7ea90d509e0b643e9dd4";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/319e4cebef10cbb636c6ea392137b52ad105336a";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
