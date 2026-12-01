{ self, inputs, ... }: {
  # Standalone home-manager configuration (for home-manager CLI on pc)
  flake.homeConfigurations."gambled@pc-gambled" = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = import inputs.nixpkgs { system = "x86_64-linux"; };
    modules = [
      self.homeModules.pcGambledHomeModule
      {
        home.username = "gambled";
        home.homeDirectory = "/home/gambled";
      }
    ];
  };

  flake.homeModules.pcGambledHomeModule = { pkgs, ... }: {
    home.stateVersion = "26.11";
    imports = [
      self.homeModules.machineCoreHome
      self.homeModules.machineDesktopHome
      inputs.nix-flatpak.homeManagerModules.nix-flatpak
      self.homeModules.sls-steam
      # self.homeModules.nix-crab
      self.homeModules.spicetify
      self.homeModules.qbittorrent
    ];

    home.packages = with pkgs; [
      # pkgs.nur.repos.Ev357.hayase
      (pkgs.callPackage ../../../pkgs/hayase/package.nix { })
      telegram-desktop
      # ludusavi
      # gamemode
      # winetricks
      # steam-rom-manager
      quiver-launcher
      # prismlauncher
      r2modman
      # fretboard
      # pywalfox-native
      polychromatic
      headsetcontrol
      guitarix
      # obs-studio
    ];

    home.file.".zshrc".text = "export LD_LIBRARY_PATH=${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.libGL}/lib/:${pkgs.libxkbcommon}/lib/:${pkgs.libx11}/lib/:${pkgs.fontconfig}/lib";
  };
}
