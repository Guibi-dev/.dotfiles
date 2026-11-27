{
  programs.aerospace = {
    enable = true;
    launchd.enable = true;

    settings = {
      enable-normalization-flatten-containers = true;
      enable-normalization-opposite-orientation-for-nested-containers = true;
      default-root-container-layout = "tiles";
      default-root-container-orientation = "auto";
      key-mapping.preset = "qwerty";
      accordion-padding = 32;

      gaps = {
        inner.horizontal = 8;
        inner.vertical = 8;
        outer.left = 0;
        outer.bottom = 0;
        outer.top = 0;
        outer.right = 0;
      };

      mode.main.binding = {
        ctrl-alt-cmd-shift-space = "mode edit";

        ctrl-alt-cmd-shift-1 = "workspace 1";
        ctrl-alt-cmd-shift-2 = "workspace 2";
        ctrl-alt-cmd-shift-3 = "workspace 3";
        ctrl-alt-cmd-shift-4 = "workspace 4";
        ctrl-alt-cmd-shift-5 = "workspace 5";
        ctrl-alt-cmd-shift-6 = "workspace 6";
        ctrl-alt-cmd-shift-7 = "workspace 7";
        ctrl-alt-cmd-shift-8 = "workspace 8";
        ctrl-alt-cmd-shift-9 = "workspace 9";
        ctrl-alt-cmd-shift-0 = "workspace 0";
        ctrl-alt-cmd-shift-d = "workspace D";
        ctrl-alt-cmd-shift-m = "workspace M";
        ctrl-alt-cmd-shift-n = "workspace N";
        ctrl-alt-cmd-shift-c = "workspace C";

        ctrl-alt-cmd-shift-up = [
          "focus up"
          "move-mouse window-lazy-center"
        ];
        ctrl-alt-cmd-shift-down = [
          "focus down"
          "move-mouse window-lazy-center"
        ];
        ctrl-alt-cmd-shift-left = [
          "focus left"
          "move-mouse window-lazy-center"
        ];
        ctrl-alt-cmd-shift-right = [
          "focus right"
          "move-mouse window-lazy-center"
        ];

        ctrl-alt-cmd-shift-w = "close";
        ctrl-alt-cmd-shift-tab = "workspace-back-and-forth";
        ctrl-alt-cmd-shift-a = "layout tiles accordion";
        ctrl-alt-cmd-shift-z = "layout floating tiling";
      };

      mode.edit.binding = {
        space = [ "mode main" ];
        esc = [ "mode main" ];
        backtick = [
          "reload-config"
          "mode main"
        ];

        "1" = "workspace 1";
        "2" = "workspace 2";
        "3" = "workspace 3";
        "4" = "workspace 4";
        "5" = "workspace 5";
        "6" = "workspace 6";
        "7" = "workspace 7";
        "8" = "workspace 8";
        "9" = "workspace 9";
        "0" = "workspace 0";
        d = "workspace D";
        m = "workspace M";
        n = "workspace N";
        c = "workspace C";

        ctrl-alt-cmd-shift-1 = "move-node-to-workspace 1";
        ctrl-alt-cmd-shift-2 = "move-node-to-workspace 2";
        ctrl-alt-cmd-shift-3 = "move-node-to-workspace 3";
        ctrl-alt-cmd-shift-4 = "move-node-to-workspace 4";
        ctrl-alt-cmd-shift-5 = "move-node-to-workspace 5";
        ctrl-alt-cmd-shift-6 = "move-node-to-workspace 6";
        ctrl-alt-cmd-shift-7 = "move-node-to-workspace 7";
        ctrl-alt-cmd-shift-8 = "move-node-to-workspace 8";
        ctrl-alt-cmd-shift-9 = "move-node-to-workspace 9";
        ctrl-alt-cmd-shift-0 = "move-node-to-workspace 0";
        tab = "workspace-back-and-forth";

        up = "move up";
        down = "move down";
        left = "move left";
        right = "move right";
        ctrl-alt-cmd-shift-up = [
          "focus up"
          "move-mouse window-lazy-center"
        ];
        ctrl-alt-cmd-shift-down = [
          "focus down"
          "move-mouse window-lazy-center"
        ];
        ctrl-alt-cmd-shift-left = [
          "focus left"
          "move-mouse window-lazy-center"
        ];
        ctrl-alt-cmd-shift-right = [
          "focus right"
          "move-mouse window-lazy-center"
        ];
        cmd-left = "move-node-to-monitor prev";
        cmd-right = "move-node-to-monitor next";
        cmd-tab = "move-workspace-to-monitor --wrap-around next";

        minus = "resize smart -64";
        equal = "resize smart +64";
        shift-minus = "resize smart -128";
        shift-equal = "resize smart +128";

        backspace = [
          "flatten-workspace-tree"
          "mode edit"
        ];
        a = "layout tiles accordion";
        z = "layout floating tiling";
        w = "close";
        shift-w = "close-all-windows-but-current";
      };

      on-window-detected = [
        {
          "if".app-name-regex-substring = "Legcord|Discord";
          run = "move-node-to-workspace D";
        }
        {
          "if".app-name-regex-substring = "Mail";
          run = "move-node-to-workspace M";
        }
        {
          "if".app-name-regex-substring = "Notion";
          run = "move-node-to-workspace N";
        }
        {
          "if".app-name-regex-substring = "Calendrier";
          run = "move-node-to-workspace C";
        }
      ];
    };
  };
}
