{ inputs, ... }: {
  config.desktop.home = { lib, pkgs, ... }: {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    programs.noctalia = {
      enable = true;
      systemd.enable = true;

      settings = {
        theme = {
          mode = "dark";
          source = "builtin";
          builtin = "Catppuccin";
        };

        wallpaper = {
          enabled = true;
          default.path = ./assets/wallpaper.png;
        };
      };
    };

    wayland.windowManager.hyprland.settings = {
      layer_rule = [
        {
          name = "noctalia-no-anim";
          match.namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$";
          no_anim = true;
        }
      ];

      permission = [
        {
          binary = "^${lib.escapeRegex (lib.getExe pkgs.noctalia)}$";
          type = "screencopy";
          mode = "allow";
        }
        {
          binary = "^${lib.escapeRegex (lib.getExe pkgs.noctalia)}$";
          type = "cursorpos";
          mode = "allow";
        }
      ];

      bind = [
        {
          _args = [
            "SUPER_L"
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd('noctalia msg panel-toggle launcher')")
            { release = true; }
          ];
        }
        {
          _args = [
            "SUPER + SHIFT + S"
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd('noctalia msg screenshot-region')")
          ];
        }
        {
          _args = [
            "PRINT"
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd('noctalia msg screenshot-fullscreen')")
          ];
        }
      ];
    };
  };

  config.desktop.nixos = {
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };
}
