{ den, lib, ... }:
let
  inherit (lib) types mkOption;

  environmentType = types.submodule (
    { name, config, ... }:
    {
      freeformType = types.attrsOf types.anything;
      imports = [ den.schema.environment ];
      config._module.args.environment = config;
      options = {
        name = mkOption {
          type = types.str;
          default = name;
          description = "Environment name";
        };

        domainName = mkOption {
          type = types.str;
          description = "Domain name for the environment";
        };
      };
    }
  );

  extendHostSchema = _: {
    options.environment = mkOption {
      type = types.str;
      description = "Environment this host belongs to";
    };
  };
in
{
  options.fleet.environments = mkOption {
    type = types.attrsOf environmentType;
    default = { };
    description = "Environment definitions";
  };

  config = {
    den.schema.host.imports = [ extendHostSchema ];

    fleet.environments = {
      dev.domainName = "dev.kidibox.net";
      prd.domainName = "kidibox.net";
    };
  };
}
