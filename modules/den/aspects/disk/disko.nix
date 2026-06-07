{ inputs, ... }:
{
  flake-file.inputs.disko.url = "github:nix-community/disko";
  flake-file.inputs.disko.inputs.nixpkgs.follows = "nixpkgs";

  den.aspects.disk.disko = {
    nixos =
      { ... }:
      {
        imports = [ inputs.disko.nixosModules.disko ];
      };
  };
}
