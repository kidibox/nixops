{ den, ... }:
{
  den.aspects.roles.default = {
    includes = with den.aspects; [
      core.security.sudo
      core.network.networking
      core.impermanence
    ];
  };
}
