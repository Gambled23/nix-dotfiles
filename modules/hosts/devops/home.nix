{ self, inputs, ... }: let
  hostName = "devops-gambled";
  userName = "gambled";
  homeDir = "/home/${userName}";
  # Same location as on NixOS, so nh, nix-rbd and the matugen nvf template keep working.
  # On the new distro: sudo git clone <repo> /etc/nixos && sudo chown -R gambled: /etc/nixos
  flakeDir = "/etc/nixos";
in {

  # devops-gambled: the same machine and setup as dev-gambled, on a non-NixOS distribution.
  # Only standalone Home Manager here. Whatever needs root (drivers, PAM, display manager,
  # daemons) comes from the distro; `devops-host-setup` covers the parts Nix can generate.
  #
  # Apply with:  nh home switch /etc/nixos -c gambled@devops-gambled
  flake.homeConfigurations."${userName}@${hostName}" = inputs.home-manager.lib.homeManagerConfiguration {
    # On NixOS these come from machineCore / machineDesktop (useGlobalPkgs = true)
    pkgs = import inputs.nixpkgs {
      system = "x86_64-linux";
      config = {
        allowUnfree = true;
        android_sdk.accept_license = true;
        joypixels.acceptLicense = true;
        permittedInsecurePackages = [ "radicle-node-1.10.3" ];
      };
      overlays = [ inputs.nixpkgsnur.overlays.default ];
    };

    # The shared modules (machineCoreHome, mangowmHome) read osConfig.networking.hostName,
    # which only exists under NixOS. This stub provides it, so they need no changes.
    # Any hostname other than pc-gambled loads mangowm/_hosts/dev-gambled.nix, as on dev.
    extraSpecialArgs.osConfig.networking.hostName = hostName;

    modules = [
      self.homeModules.gambledModule # exactly the same home as dev-gambled
      self.homeModules.devops-gambledModule
      {
        home.username = userName;
        home.homeDirectory = homeDir;
      }
    ];
  };

  # What NixOS gives dev-gambled at system level, ported to Home Manager
  flake.homeModules.devops-gambledModule = { config, pkgs, lib, ... }: let
    myPkgs = self.packages.${pkgs.stdenv.hostPlatform.system};
    profileBin = "${config.home.profileDirectory}/bin";

    # Reuse the NixOS modules' values (single source of truth, nothing duplicated)
    # flake-parts wraps them as { _file; imports = [ module ]; }
    unwrap = m: if builtins.isFunction m then m else unwrap (builtins.head m.imports);
    nixosCachix = ((unwrap self.nixosModules.cachix) { inherit pkgs lib; }).nix.settings;
    nixosSyncthing = ((unwrap self.nixosModules.syncthing) { inherit pkgs lib; }).services.syncthing;

    # --- Scripts: Home Manager versions of nix-rbd and agc (the originals call `nh os` / sudo)
    nix-rbd = pkgs.writeShellScriptBin "nix-rbd" ''
      set -e
      do_update=false
      do_sync=false
      for arg in "$@"; do
        case "$arg" in
          -u|--update) do_update=true ;;
          -s|--sync) do_sync=true ;;
          switch|boot) ;; # Home Manager has no "boot": always switch
          *) echo "Unknown option: $arg" >&2; exit 1 ;;
        esac
      done

      on_error() {
        trap - ERR
        ${pkgs.libnotify}/bin/notify-send "nix-rbd" "Rebuild failed" -u critical -a "Nix" -i "${pkgs.pantheon.elementary-icon-theme}/share/icons/elementary/status/symbolic/process-error-symbolic.svg"
      }
      trap on_error ERR

      cd ${flakeDir}
      git pull
      git add --all

      if [[ "$do_update" = true ]]; then
        nix flake update
      fi

      nh home switch . -c "${userName}@${hostName}"

      if [[ "$do_sync" = true ]]; then
        git restore --staged modules/features/ricing/shells/noctalia/_Colors/nvf.nix modules/features/ricing/shells/noctalia/_Colors/spicetify.ini modules/features/ricing/shells/noctalia/_Colors/starship.toml
        git commit -m "nix-rbd switch from ${hostName}" || echo "No changes to commit"
        git push
      fi

      ${pkgs.libnotify}/bin/notify-send "nix-rbd" "Rebuild complete" -a "Nix" -i "${pkgs.pantheon.elementary-icon-theme}/share/icons/elementary/status/symbolic/process-completed-symbolic.svg"

      if [[ "$do_update" = true ]]; then
        agc
      fi
    '';

    agc = pkgs.writeShellScriptBin "agc" ''
      nh clean user
      rm -rf ${homeDir}/.cache/
      ${pkgs.gum}/bin/gum style --align center --width 50 --margin "1" --padding "1" "Sistema limpiado"
    '';

    # --- Files the distro has to install (copied by devops-host-setup)
    mangoSession = pkgs.writeShellScript "mango-session" ''
      # Load Home Manager's variables before starting the compositor from the display manager
      if [ -f "${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh" ]; then
        . "${config.home.profileDirectory}/etc/profile.d/hm-session-vars.sh"
      fi
      export XDG_CURRENT_DESKTOP=mango XDG_SESSION_TYPE=wayland XDG_SESSION_DESKTOP=mango
      exec ${config.wayland.windowManager.mango.package}/bin/mango "$@"
    '';

    mangoDesktopEntry = pkgs.writeText "mango.desktop" ''
      [Desktop Entry]
      Name=Mango (Nix)
      Comment=mango wayland compositor from Home Manager
      Exec=${mangoSession}
      Type=Application
      DesktopNames=mango
    '';

    # Same rules as machineCore + machineDesktop
    udevRules = pkgs.writeText "99-gambled.rules" ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0666"
      ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="18d1", ATTR{idProduct}=="4ee7", ATTR{serial}=="45221FDAS003GN", TAG+="systemd", ENV{SYSTEMD_USER_WANTS}+="phone-scrcpy.service"
    '';

    devops-host-setup = pkgs.writeShellScriptBin "devops-host-setup" ''
      # One-time, root-level setup that Home Manager cannot do. Safe to re-run.
      set -e

      echo "==> Session: Mango in the display manager"
      sudo install -Dm644 ${mangoDesktopEntry} /usr/share/wayland-sessions/mango-nix.desktop

      echo "==> udev rules (hidraw, Pixel -> phone-scrcpy)"
      sudo install -Dm644 ${udevRules} /etc/udev/rules.d/99-gambled.rules
      sudo udevadm control --reload-rules && sudo udevadm trigger || true

      echo "==> GPU drivers for Nix apps (/run/opengl-driver)"
      sudo ${config.targets.genericLinux.gpu.setupPackage}/bin/non-nixos-gpu-setup

      echo "==> Nix: trusted-users (needed for devenv and the cachix caches)"
      if ! grep -qE '^\s*trusted-users.*\b${userName}\b' /etc/nix/nix.conf 2>/dev/null; then
        echo "trusted-users = root ${userName}" | sudo tee -a /etc/nix/nix.conf
        sudo systemctl restart nix-daemon || true
      fi

      echo "==> Groups (only the ones the distro has)"
      for g in wheel sudo networkmanager audio video render input dialout i2c uinput docker libvirt kvm adbusers plugdev; do
        if getent group "$g" >/dev/null; then sudo usermod -aG "$g" ${userName}; fi
      done

      echo
      echo "Done. Log out, then choose 'Mango (Nix)' in your display manager."
    '';
  in {
    imports = [
      inputs.nix-index-database.homeModules.default
    ];

    # ---------- Non-NixOS integration
    targets.genericLinux.enable = true; # XDG_DATA_DIRS, terminfo, locales...
    targets.genericLinux.gpu.enable = true; # Mesa/amdgpu for mango, quickshell, kitty, zed, chrome...

    # ---------- Nix (on NixOS: machineCore + cachix). trusted-users goes in /etc/nix/nix.conf
    nix.package = lib.mkDefault pkgs.nix; # used to generate ~/.config/nix/nix.conf only
    nix.settings = {
      inherit (nixosCachix) substituters trusted-public-keys;
      download-buffer-size = 524288000;
      experimental-features = [ "nix-command" "flakes" "pipe-operators" ];
    };

    programs.nh = {
      enable = true;
      flake = flakeDir;
      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 3";
    };
    programs.nix-index-database.comma.enable = true;
    programs.pay-respects.enable = true;

    # ---------- Packages that NixOS installs via environment.systemPackages
    home.packages = (with pkgs; [
      # machineCore
      cachix.bin
      nixd
      nil
      # machineDesktop
      cliphist
      wl-clipboard
      brightnessctl
      ddcutil
      kdePackages.qtwebsockets
      kdePackages.qt6ct
      kdePackages.qtwayland
      pulsemeeter
      # mangowm (NixOS module)
      wlr-randr
      xwayland
      slurp
      # programs.moonlight-qt (bind SUPER+o)
      moonlight-qt
      # fonts.packages
      nerd-fonts.jetbrains-mono
      nerd-fonts.caskaydia-cove
      texlivePackages.alfaslabone
    ]) ++ [
      # coreScripts / desktopScripts
      nix-rbd
      agc
      myPkgs.ssh-github
      myPkgs.display-device
      myPkgs.scrcpy-desktop
      myPkgs.scrcpy-phone
      devops-host-setup
    ];

    fonts.fontconfig.enable = true;

    home.sessionVariables = {
      EDITOR = "vim";
      PAGER = "bat";
    };

    # ---------- Portals (on NixOS: mangowm.nix + the mango NixOS module)
    xdg.portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
        xdg-desktop-portal-gnome
      ];
      configPackages = [ config.wayland.windowManager.mango.package ];
      config = {
        common.default = [ "wlr" "gtk" ];
        mango = {
          default = [ "gtk" ];
          "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
          "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
          "org.freedesktop.impl.portal.ScreenShot" = [ "wlr" ];
          "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
          "org.freedesktop.impl.portal.Inhibit" = [ ];
        };
      };
    };
    xdg.configFile."xdg-desktop-portal-wlr/config".text = ''
      [screencast]
      chooser_type=simple
      chooser_cmd=${pkgs.slurp}/bin/slurp -f 'Monitor: %o' -or
    '';

    # ---------- Services (on NixOS: system modules)
    services.syncthing = {
      enable = true;
      inherit (nixosSyncthing) guiAddress overrideFolders settings;
    };

    # The indicator already starts from mango's exec_once
    services.kdeconnect.enable = true;

    # machineDesktop: Pixel audio over scrcpy (triggered by the udev rule)
    systemd.user.services.phone-scrcpy = {
      Unit.Description = "Launch scrcpy audio on Pixel connected";
      Service = {
        Type = "simple";
        Restart = "no";
        ExecStart = "${pkgs.writeShellScript "launch-scrcpy" ''
          ${pkgs.android-tools}/bin/adb wait-for-device
          ${pkgs.libnotify}/bin/notify-send "Phone Connected" "Audio routing started" -a "Phone"  -i "${pkgs.papirus-icon-theme}/share/icons/Papirus/24x24/panel/smartphoneconnected.svg"
          ${pkgs.scrcpy}/bin/scrcpy --no-video --no-window --no-control --serial=45221FDAS003GN
          ${pkgs.libnotify}/bin/notify-send "Phone Disconnected" "Audio routing stopped" -a "Phone"  -i "${pkgs.papirus-icon-theme}/share/icons/Papirus/24x24/panel/smartphonedisconnected.svg"
        ''}";
      };
    };

    # ---------- Adjustments to shared modules, for this host only
    # Bind SUPER+n: `nh os switch` -> `nh home switch` (the rest of binds.nix is untouched)
    wayland.windowManager.mango.settings.bind = lib.mkForce (map
      (builtins.replaceStrings [ "-e nh os switch" ] [ "-e nh home switch" ])
      (import ../../features/desktop/wm/mangowm/_configs/binds.nix { inherit pkgs config lib; })
        .wayland.windowManager.mango.settings.bind);

    # Chrome is not at /etc/profiles/per-user/... outside NixOS
    programs.mcp.servers.chrome-devtools-mcp = {
      args = lib.mkForce [
        "-y"
        "chrome-devtools-mcp@latest"
        "--executablePath=${profileBin}/google-chrome"
      ];
      env = lib.mkForce {
        PUPPETEER_EXECUTABLE_PATH = "${profileBin}/google-chrome";
        CHROME_PATH = "${profileBin}/google-chrome";
        CHROME_BIN = "${profileBin}/google-chrome";
      };
    };

    # These plugins are no longer in dms-plugin-registry (they also break the current dev-gambled)
    programs.dank-material-shell.plugins = lib.genAttrs
      [ "applePhotos" "appleReminders" "appleWeather" "appleNotes" ]
      (_: { enable = lib.mkForce false; });
  };
}
