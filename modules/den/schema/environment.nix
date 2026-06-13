{
  lib,
  den,
  ...
}:
let
  inherit (lib) mkOption types;
  environmentType = types.submodule (
    { name, config, ... }:
    {
      imports = [ den.schema.environment ];
      config._module.args.environment = config;
      options = {
        name = lib.mkOption {
          type = types.str;
          default = name;
        };
        domain = mkOption {
          type = types.str;
          description = "Domain name environment";
        };
        aspect = mkOption {
          type = lib.types.raw;
          default = den.aspects.${name} or { };
          defaultText = "den.aspects.<name>";
          description = "Aspect that configures this environment";
        };
      };
    }
  );

  extendHostSchema =
    { ... }:
    {
      options.environment = mkOption {
        type = types.str;
        description = "Environment this host belongs to";
      };
    };
in
{
  options.den.environments = mkOption {
    # type = types.attrsOf (types.submodule { imports = [ den.schema.environment ]; });
    type = types.attrsOf environmentType;
    default = { };
  };

  config.den.schema.host.imports = [ extendHostSchema ];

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
