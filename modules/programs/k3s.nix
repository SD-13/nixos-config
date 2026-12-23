{
  flake.modules.nixos.k3s = { config, pkgs, ... }: {
    networking.firewall.allowedTCPPorts = [
      6444 # k3s: required so that pods can reach the API server (running on port 6443 by default)
      # 2379 # k3s, etcd clients: required if using a "High Availability Embedded etcd" configuration
      # 2380 # k3s, etcd peers: required if using a "High Availability Embedded etcd" configuration
    ];
    networking.firewall.allowedUDPPorts = [
      # 8472 # k3s, flannel: required if using multi-node for inter-node networking
    ];
    services.k3s = {
      enable = true;
      package = pkgs.k3s_1_34;
      role = "server";
      extraFlags = [
        "--cluster-init --disable traefik"
        "--write-kubeconfig=/home/${config.primaryUser}/.kube/config"
        "--write-kubeconfig-mode=0600"
        "--https-listen-port=6444"
      ];
    };

    systemd.services.k3s.path = [ pkgs.apparmor-parser ];
  };

}
