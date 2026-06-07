{
  den.aspects.core.network.networking = {
    nixos =
      # { environment, host, ... }:
      { host, ... }:
      {
        networking = {
          hostName = host.name;
          # domain = "${host.environment}.${environment.domain}";
          hostId = builtins.substring 0 8 (builtins.hashString "md5" host.name);

          useNetworkd = true;
          useDHCP = false;

          dhcpcd.enable = false;
        };

        systemd.network = {
          enable = true;
          wait-online.enable = false;
        };
      };
  };
}
