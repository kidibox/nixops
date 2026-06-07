{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  den.aspects.services.k3s = {
    settings = {
      clusterName = mkOption {
        type = types.str;
        description = "Name of the den.clusters entry this host belogns to";
      };
    };

    k3s-nodes =
      { environment, host, ... }:
      {
        inherit environment;
        hostname = host.name;
      };

    # Persist k3s and kubeconfig state across reboots
    persist = {
      directories = [
        "/var/lib/rancher"
        "/var/lib/kubelet"
        "/etc/rancher"
      ];
    };

    nixos =
      { ... }:
      {

        services.k3s = {
          enable = true;
          role = "server";
          gracefulNodeShutdown.enable = true;
          disable = [
            "kube-proxy"
            "servicelb"
            "network-policy"
            "traefik"
            "metrics-server"
          ];
          extraFlags = [
            "--flannel-backend=none"
            "--kubelet-arg=register-with-taints=node.cilium.io/agent-not-ready:NoExecute"
          ];

          # Static manifests dir — k3s auto-applies every YAML here.
          # Replaces the old helmfile.yaml approach.
          # manifests = {
          #   cilium.source = "${ciliumManifests}";
          # };
        };
      };
  };
}
