{ inputs, ... }:
{
  flake-file.inputs.disko.url = "github:nix-community/disko";
  flake-file.inputs.disko.inputs.nixpkgs.follows = "nixpkgs";

  den.aspects.disko = {
    nixos =
      { config, ... }:
      let
        # Workaround: nixpkgs >= 25.11 changed vmTools to require kernel.target
        # via kernelImage, but disko passes pkgs.aggregateModules(...) as kernel
        # which strips the target attribute. Propagate it from the kernel package.
        # See: https://github.com/nix-community/disko/pull/1170
        kernelTarget = config.boot.kernelPackages.kernel.target;
        fixVmToolsKernel = final: prev: {
          vmTools = prev.vmTools.override {
            kernelImage = kernelTarget;
          };
        };
      in
      {
        imports = [ inputs.disko.nixosModules.disko ];

        nixpkgs.overlays = [ fixVmToolsKernel ];

        virtualisation.vmVariantWithDisko = {
          nixpkgs.overlays = [ fixVmToolsKernel ];
        };
      };
  };
}
