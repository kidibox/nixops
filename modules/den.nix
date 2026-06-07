{
  inputs,
  den,
  lib,
  ...
}:
{
  flake.den = den;

  imports = [
    (inputs.flake-file.flakeModules.dendritic or { })
    (inputs.den.flakeModules.dendritic or { })
  ];

  flake-file.inputs = {
    den.url = "github:sini/den/feat/entity-gen-schema-port";
    gen-schema = {
      url = "github:sini/gen-schema";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    gen-algebra.url = "github:sini/gen-algebra";

    flake-file.url = "github:denful/flake-file";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  systems = [ "x86_64-linux" ];

  # den.default = {
  #   includes = [
  #     den.batteries.define-user
  #     den.batteries.hostname
  #   ];
  #   nixos.system.stateVersion = "26.05";
  #   homeManager.home.stateVersion = "26.05";
  # };

  # den.schema.user.classes = lib.mkDefault [ "homeManager" ];
}
