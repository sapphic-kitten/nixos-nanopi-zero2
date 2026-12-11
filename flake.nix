{
  description = "Kernel and U-Boot for NanoPi Zero2";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "aarch64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
  in {
    packages.${system} = {
      linux_6_18 = import ./kernel.nix pkgs;
      uboot = import ./uboot.nix pkgs;
    };
  };
}
