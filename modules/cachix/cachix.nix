{ self, inputs, ... }: {
  flake.nixosModules.cachix = { pkgs, lib, ... }: {
    nix = {
      settings = {
        substituters = [
          "https://hyprland.cachix.org"
          "https://vicinae.cachix.org"
          "https://yazi.cachix.org"
          "https://cache.nixos.org/"
          "https://nvf.cachix.org"
          "https://neovim-nightly.cachix.org/"
          "https://noctalia.cachix.org"
          "https://jovian.cachix.org/"
          "https://niri.cachix.org/"
          "https://nix-community.cachix.org/"
          "https://nix-cache.duxlabs.dev"
        ];

        trusted-substituters = [
          "https://hyprland.cachix.org"
          "https://vicinae.cachix.org"
          "https://yazi.cachix.org"
          "https://cache.nixos.org/"
          "https://nvf.cachix.org"
          "https://neovim-nightly.cachix.org/"
          "https://noctalia.cachix.org"
          "https://jovian.cachix.org/"
          "https://niri.cachix.org/"
          "https://nix-community.cachix.org/"
          "https://nix-cache.duxlabs.dev"
        ];

        trusted-public-keys = [
          "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
          "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc="
          "yazi.cachix.org-1:Dcdz63NZKfvUCbDGngQDAZq6kOroIrFoyO064uvLh8k="
          "nvf.cachix.org-1:GMQWiUhZ6ux9D5CvFFMwnc2nFrUHTeGaXRlVBXo+naI="
          "neovim-flake.cachix.org-1:iyQ6lHFhnB5UkVpxhQqLJbneWBTzM8LBYOFPLNH4qZw="
          "neovim-nightly.cachix.org-1:feIoInHRevVEplgdZvQDjhp11kYASYCE2NGY9hNrwxY="
          "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
          "jovian.cachix.org-1:8Vq4Txku6VZIRhYrHYki3Ab9XHJRoWmdYqMqj4rB/Uc="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "dux-1:lrBykuzHKu9F6WsCbK83C9/uOrfqUY1kflRZtrUcMF0="
        ];
      };
    };
  };
}
