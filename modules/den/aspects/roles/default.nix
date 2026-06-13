{ den, ... }:
{
  den.aspects.roles.default = {
    includes = with den.aspects; [
      core
      # impermanence
      # impermanence.tmpfs
    ];
  };
}
