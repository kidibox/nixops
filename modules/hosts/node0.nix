{ den, ... }:
{
  den.hosts.x86_64-linux.node0 = {
    environment = "dev";
    system-owner = "kid";
    settings = {
      # disk.zfs-disk-single.device_id = "/dev/disk/by-id/nvme-NVMe_CA6-8D1024_00230650035M";
    };
  };

  den.aspects.node0 = {
    includes = with den.aspects; [
      roles.default
      roles.server
      impermanence
      impermanence.tmpfs
      disko.zfs-disk-single
      services.k3s
    ];

    nixos =
      { pkgs, ... }:
      {
        # disko.devices.disk.main.device = "/dev/vda";

        environment.defaultPackages = [ ];
        environment.systemPackages = with pkgs; [ htop ];
      };
  };
}
