{
  lib,
  den,
  ...
}:
let
  inherit (lib) mkOption types;
in
{
  options.den.environments = mkOption {
    type = types.attrsOf den.schema.environment;
  };

  config.den.schema.environment = {
    isEntity = true;

    imports = [
      (
        { ... }:
        {
          options = {
            domain = mkOption {
              type = types.str;
              description = "Base domain for the environment";
            };
          };
        }
      )
    ];
  };
}
