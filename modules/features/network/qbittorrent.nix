{ self, inputs, ... }: {
  flake.nixosModules.qbittorrent = { pkgs, ... }: {

    services.qbittorrent = {
      enable = true;
      openFirewall = true;
      webuiPort = 8080;
    };
  };
}
