{
  den,
  lib,
  inputs,
  ...
}:
{
  flake-file.inputs.impermanence.url = "github:nix-community/impermanence";

  den.aspects.core.impermanence = {
    includes = [
      den.aspects.core.impermanence.persist-collector
    ];

    settings = {
      wipeRootOnBoot = lib.mkOption {
        type = lib.types.bool;
        description = "Roll the root filesystem back to a pristine state on boot";
        default = true;
      };
      wipeHomeOnBoot = lib.mkOption {
        type = lib.types.bool;
        description = "Roll the home filesystem back to a pristine state on boot";
        default = true;
      };
    };

    nixos =
      { ... }:
      {
        imports = [
          inputs.impermanence.nixosModules.impermanence
        ];

        environment.persistence = {
          "/cache" = {
            enable = true;
            persistentStoragePath = "/cache";
            hideMounts = true;
            directories = [
              "/var/lib/nixos"
              "/var/tmp"
            ];
          };
          "/persist" = {
            enable = true;
            hideMounts = true;
            files = [
              "/etc/machine-id"
            ];
            directories = [ ];
          };
        };
      };
  };
}
