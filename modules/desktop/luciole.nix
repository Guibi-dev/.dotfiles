{ inputs, ... }: {
  config.desktop.home = { lib, ... }: {
    imports = [
      inputs.luciole.homeModules.default
    ];

    programs.luciole = {
      enable = true;
      settings = {
        browser = {
          color_scheme = "dark";
          show_hidden = true;
          hidden_last = true;
          remember_folder_views = true;
          show_backups = false;
          show_close_buttons = false;
          filename_truncation = "end";
          single_click_location_edit = true;
          use_ssd = false;
          chooser_hidden_last = true;
          chooser_show_hidden = true;
          chooser_show_preview = true;
        };
      };
    };

    wayland.windowManager.hyprland.settings = {
      bind = [
        {
          _args = [
            "SUPER + E"
            (lib.generators.mkLuaInline "hl.dsp.exec_cmd('runapp luciole')")
          ];
        }
      ];
    };
  };

  config.desktop.nixos = { pkgs, ... }: {
    services.gvfs.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];

      config.common."org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
      ];
    };

    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [
        "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };
}
