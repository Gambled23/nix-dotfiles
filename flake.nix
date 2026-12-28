{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    yazi-relative-motions.url = "github:Gambled23/nixpkgs/yazi-relative-motions";
    nuvio.url = "github:griffi-gh/nixpkgs/init-nuvio";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
    omnibin.url = "github:fzakaria/omnibin";

    nixcord.url = "github:kaylorben/nixcord";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    spotifast = {
      url = "github:crmne/spotifast";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    nvf.url = "github:NotAShelf/nvf";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    jovian-nixos.url = "github:Jovian-Experiments/Jovian-NixOS";
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    mangowm = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    vicinae = {
      url = "github:vicinaehq/vicinae";
      # inputs.nixpkgs.follows = "nixpkgs";
    };
    vicinae-extensions = {
      url = "github:vicinaehq/extensions";
      # inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nixpkgs-xr.url = "github:nix-community/nixpkgs-xr";
    # hyprland.url = "github:hyprwm/Hyprland";
    # hyprland-plugins.url = "github:hyprwm/Hyprland-plugins";

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sls-steam = {
      url = "github:AceSLS/SLSsteam";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    accela = {
      url = "github:ciscosweater/enter-the-wired";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Nur repo for firefox extensions
    nixpkgsnur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    iris = {
      url = "github:versenilvis/iris";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    skwd = {
      url = "github:liixini/skwd-wall/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # moonshine = {
    #   url = "github:hgaiser/moonshine";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    # metrolist = {
    #   url = "github:MetrolistGroup/Metrolist";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    nix-crab = {
      url = "github:ItszFinn/nix-crab";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # niri = {
    #   url = "github:sodiboo/niri-flake";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # monique = {
    #   url = "github:ToRvaLDz/monique";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # dolphin-overlay.url = "github:rumboon/dolphin-overlay";

    # ambxst.url = "github:Axenide/Ambxst";

    # DUX
    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dms-plugin-registry = {
      url = "github:AvengeMedia/dms-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-files = {
      url = "github:duxlabs-dev/dux-files";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dux-calendar = {
      url = "github:duxlabs-dev/dux-calendar";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dux-greeter = {
      url = "github:duxlabs-dev/dux-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    community-templates = {
      url = "github:noctalia-dev/community-templates";
      flake = false;
    };

    # AI skill
    cybersecurity-skills = {
      url = "github:briiirussell/cybersecurity-skills";
      flake = false;
    };

    # pengvin.url = "path:/home/gambled/Codes/PengVIn";

    # zen-browser = {
    #   url = "github:youwen5/zen-browser-flake";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # cng-plus-ml = {
    #   url = "path:/home/gambled/Codes/cng-plus-ml";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };

    # Alpha
    alpha-server = {
      url = "git+ssh://git@github.com/AlphaFintechMx/nixos.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);
}
