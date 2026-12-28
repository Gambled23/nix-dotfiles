{ self, inputs, ... }: {

  # This is your module that imports and configures home-manager
  flake.nixosModules.myHomeManager = { pkgs, ... }: {
    imports = [
      inputs.home-manager.nixosModules.default # import official home-manager NixOS module
      inputs.sops-nix.nixosModules.sops
    ];
#
#     sops.age.keyFile = "/home/gambled/.config/sops/age/keys.txt";
#     sops.defaultSopsFile = "${self}/secrets/secrets.yaml";

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
    };
  };
}
