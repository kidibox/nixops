{
  lib,
  den,
  config,
  ...
}:
let
  inherit (den.lib.policy) resolve;
  inherit (config.den) environments;
in
{
  # flake -> fleet: single fleet entity (fires at flake scope).
  den.policies.to-fleet =
    { self, ... }:
    [
      (resolve.to "fleet" {
        fleet = {
          name = "fleet";
        };
      })
    ];

  # fleet -> environments: fan out per registered environment.
  den.policies.fleet-to-envs =
    { self, ... }:
    lib.mapAttrsToList (
      name: env:
      resolve.to "environment" {
        environment = env // {
          inherit name;
        };
      }
    ) environments;

  # environment -> hosts: walk den.hosts whose environment matches.
  den.policies.env-to-hosts =
    { environment, ... }:
    # let
    #   inherit (config) fleet;
    # in
    lib.concatMap (
      system:
      lib.concatMap (
        hostname:
        let
          hostCfg = den.hosts.${system}.${hostname};
        in
        lib.optionals ((hostCfg.environment or "prod") == environment.name && hostCfg.intoAttr != [ ]) [
          (resolve.to "host" {
            host = hostCfg;

          })
          (den.lib.policy.instantiate hostCfg)
        ]
      ) (builtins.attrNames (den.hosts.${system} or { }))
    ) (builtins.attrNames (den.hosts or { }));

  # Schema wiring
  den.schema.flake.includes = [ den.policies.to-fleet ];
  den.schema.fleet.includes = [ den.policies.fleet-to-envs ];
  den.schema.environment.includes = [ den.policies.env-to-hosts ];

  # Fleet handles host instantiation -- exclude default walking policies.
  den.schema.flake-system.excludes = [
    # den.policies.system-to-os-outputs
    den.policies.system-to-hm-outputs
  ];

  # Exclude den's built-in host-to-users (fleet user policies replace it).
  # den.schema.host.excludes = [ den.policies.host-to-users ];
}
