{
  config,
  den,
  lib,
  ...
}:
{
  den.schema.user.classes = lib.mkDefault [ "homeManager" ];
  den.schema.environment.isEntity = true;

  # Fleet handles host/home instantiation — exclude default walking policies.
  den.schema.flake-system.excludes = [
    den.policies.system-to-os-outputs
    den.policies.system-to-hm-outputs
  ];

  den.hosts.x86_64-linux.node0 = {
    environment = "dev";
  };

  den.default = {
    nixos.system.stateVersion = "26.05";
    homeManager.home.stateVersion = "26.05";
  };

  den.default.includes = [
    den.batteries.define-user
    den.batteries.hostname
    den.aspects.ssh-keys
  ];

  den.systems = [ "x86_64-linux" ];

  flake.den = config.den;
}
