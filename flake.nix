{
  description = "nixpkgs-unstable pinned to fixed setbacks";

  inputs = {
    nixpkgs-1d.url = "github:NixOS/nixpkgs/9166c1c574e359658c018c4a8a852ded7e553a18";
    nixpkgs-2d.url = "github:NixOS/nixpkgs/0239e8531fa85b5e6c75eb4bac462c20a9aae230";
    nixpkgs-3d.url = "github:NixOS/nixpkgs/0239e8531fa85b5e6c75eb4bac462c20a9aae230";
    nixpkgs-5d.url = "github:NixOS/nixpkgs/478c8314389ef60a6286b825d8ab363ab62f73bd";
    nixpkgs-7d.url = "github:NixOS/nixpkgs/7687e73ff4391c39d61e37f5628756e47bfb0cdf";
    nixpkgs-14d.url = "github:NixOS/nixpkgs/619c39f6eac5d1ed6b8f073a9414baf7034b2356";
    nixpkgs-30d.url = "github:NixOS/nixpkgs/4fe25e12eb9f4c744966dd3de5a05246cf098601";
    nixpkgs-60d.url = "github:NixOS/nixpkgs/39ad350a0602fa0a58a544344e3e9187526ea45c";
  };

  outputs = inputs: {
    info = builtins.mapAttrs (_: input: {
      inherit (input) rev lastModifiedDate;
    }) (removeAttrs inputs [ "self" ]);
  };
}
