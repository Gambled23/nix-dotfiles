{ inputs, ... }: {
  flake.nixosModules.pengvin = { pkgs, ... }: {
    environment.systemPackages = [
      inputs.pengvin.packages.${pkgs.stdenv.hostPlatform.system}.pengvin
    ];

    # Reglas udev para mandos que incluye el repo (DualSense / 8BitDo)
    services.udev.packages = [
      (pkgs.runCommand "pengvin-udev" { } ''
        mkdir -p $out/lib/udev/rules.d
        cp ${inputs.pengvin}/udev/*.rules $out/lib/udev/rules.d/
      '')
    ];
  };
}
