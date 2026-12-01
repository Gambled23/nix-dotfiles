{ self, inputs, ... }: {
  # SSH Service
  flake.nixosModules.ssh = { pkgs, lib, ... }: {
    services.openssh = {
      enable = true;
      openFirewall = true;
      allowSFTP = true;
      settings = { 
        PasswordAuthentication = true;
        AllowUsers = [ "gambled" ];
        X11Forwarding = true;
      };
    };
  };

  # Host configurations
  flake.homeModules.ssh = { pkgs, lib, ... }: {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "alpha-server" = {
          HostName = "ec2-98-89-51-199.compute-1.amazonaws.com";
          User = "alpha";
          IdentityFile = "~/.ssh/gambled.pub";
        };
        "server-gambled" = {
          HostName = "server-gambled";
          User = "gambled";
        };
        "pc-gambled" = {
          HostName = "pc-gambled";
          User = "gambled";
        };
        "dev-gambled" = {
          HostName = "dev-gambled";
          User = "gambled";
        };
        "opc_host" = {
          HostName = "159.54.132.208";
          User = "opc";
          IdentityFile = "~/.ssh/1725397286042.key";
        };
      };
    };
  };
}
