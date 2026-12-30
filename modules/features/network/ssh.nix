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
  flake.homeModules.ssh = { config, lib, osConfig, ... }:
  let
    host = osConfig.networking.hostName;
    sshDir = "${config.home.homeDirectory}/.ssh";

    # Llaves compartidas por todos los hosts: secrets/ssh.yaml
    sharedFile = "${self}/secrets/ssh.yaml";
    sharedKeys = [ "1725397286042.key" "alpha-deployer" "alpha-server" "gambled.pub" ];

    # Llaves propias de cada host: secrets/hosts/<hostname>.yaml (opcional)
    hostFile = "${self}/secrets/hosts/${host}.yaml";
    hostKeys = lib.optionals (builtins.pathExists hostFile) [ "id_ed25519" ];

    # Cada secreto "ssh/<name>" se descifra en ~/.ssh/<name>
    mkKeys = file: names: lib.listToAttrs (map (name: lib.nameValuePair "ssh/${name}" {
      sopsFile = file;
      path = "${sshDir}/${name}";
      mode = "0600";
    }) names);

    key = name: config.sops.secrets."ssh/${name}".path;
  in {
    imports = [ inputs.sops-nix.homeManagerModules.sops ];

    sops = {
      age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
      secrets = mkKeys sharedFile sharedKeys // mkKeys hostFile hostKeys;
    };

    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings = {
        "alpha-server" = {
          HostName = "ec2-98-89-51-199.compute-1.amazonaws.com";
          User = "alpha";
          IdentityFile = key "gambled.pub";
          IdentitiesOnly = true;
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
          IdentityFile = key "1725397286042.key";
          IdentitiesOnly = true;
        };
      };
    };
  };
}
