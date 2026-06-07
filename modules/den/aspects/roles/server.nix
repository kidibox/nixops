{ lib, ... }:
{
  den.aspects.roles.server = {
    nixos = { ... }: {
      systemd.targets =
        lib.genAttrs
          [
            "sleep"
            "suspend"
            "hibernate"
            "hybrid-sleep"
          ]
          (_: {
            enable = false;
            unitConfig.DefaultDependencies = false;
          });
    };
  };
}
