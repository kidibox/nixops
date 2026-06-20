{
  den.aspects.core = {
    nixos =
      { environment, host, ... }:
      {
        networking = {
          hostName = host.name;
          domain = environment.domainName;
          hostId = builtins.substring 0 8 (builtins.hashString "md5" host.name);

          useNetworkd = true;
          useDHCP = true;

          dhcpcd.enable = false;
        };

        systemd.network = {
          enable = true;
          wait-online.anyInterface = true;
        };
      };
  };
}
