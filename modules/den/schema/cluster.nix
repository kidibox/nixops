{
  lib,
  ...
}:
let
  inherit (lib) mkOption types;

  # networkType = types.submodule {
  #   options = {
  #     cidr = mkOption {
  #       type = types.str;
  #       description = "Network CIDR (e.g. 10.0.0.0/24)";
  #     };
  #
  #     description = mkOption {
  #       type = types.str;
  #       description = "Description of the network";
  #     };
  #   };
  # };
in
{
  config = {
    den.schema.cluster = {

      isEntity = true;

      imports = [
        (_: {
          options = {
            # TODO: replace with environment reference
            environment = mkOption {
              type = types.str;
              description = "Environment that the cluster belongs to";
            };

            role = mkOption {
              type = types.str;
              description = "Host role for auto-discovery. Hosts in the cluster's environment with this role are included.";
              default = "k3s";
            };

            # networks = mkOption {
            #   types = types.attrsOf networkType;
            #   default = { };
            #   description = "Cluster network definitions";
            # };
          };
        })
      ];
    };
  };
}
