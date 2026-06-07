{
  den.aspects.core.security.sudo = {
    nixos =
      { ... }:
      {
        security = {
          sudo.enable = false;
          sudo-rs = {
            enable = true;
            execWheelOnly = true;
            wheelNeedsPassword = true;
          };
        };
      };
  };
}
