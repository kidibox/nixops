{
  den.aspects.impermanence.tempfs = {
    nixos =
      { ... }:
      {
        boot.tmp = {
          useTmpfs = true;
          cleanOnBoot = true;
        };
      };
  };
}
