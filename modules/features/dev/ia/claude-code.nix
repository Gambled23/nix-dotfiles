{ self, inputs, pkgs, ... }: {
  flake.homeModules.claude-code = { lib, ... }:
  let
    cyberSkillsDir = inputs.cybersecurity-skills + "/skills";
    cyberSkills = lib.filterAttrs
      (name: type: type == "directory" && !lib.hasPrefix "." name)
      (builtins.readDir cyberSkillsDir);
    cyberSkillsAttrs = lib.mapAttrs' (name: _:
      lib.nameValuePair name (cyberSkillsDir + "/${name}")
    ) cyberSkills;
  in {
    programs.claude-code = {
      enable = true;
      enableMcpIntegration = true;
      mutableSettings = true;
  
      commands = {
        "alpha/addcontext" = ''
          I'm hosting my apps on 'ssh alpha-server', use that to read logs.
          My apps are:
          /home/gambled/Codes/administrativo
          /home/gambled/Codes/cng-qr
          /home/gambled/Codes/factorio
          /home/gambled/Codes/facturacion
          /home/gambled/Codes/financiero
          /home/gambled/Codes/GrandCardon
          /home/gambled/Codes/identity
          /home/gambled/Codes/minutas
          /home/gambled/Codes/mindcare-app
          /home/gambled/Codes/nixos-alpha-server
          /home/gambled/Codes/FINOR
          /home/gambled/Codes/open-bsp-ui
          /home/gambled/Codes/quiniela
          /home/gambled/Codes/template-fullstack
          /home/gambled/Codes/cng-plus-ml
          They're all using nix and devenv environments.
        '';
        "git/fixissue" = "Please using gh analyze and fix issue number: {{args}}. Commit the changes and provide a summary of the fix. create a pull request in github repo via github mcp";
      };
      settings = { };
      skills = {
        m3e = ./skills/material-design-3-ui/SKILL.md;
        ml-best-practices = ./skills/ml-best-practices/SKILL.md;
        cng-diseno = ./skills/cng-diseno/SKILL.md;
      } // cyberSkillsAttrs;
    };
  };
}
