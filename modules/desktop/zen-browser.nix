{ inputs, ... }:
{
  config.desktop.home = {
    imports = [
      inputs.zen-browser.homeModules.default
    ];

    programs.zen-browser = {
      enable = true;
      setAsDefaultBrowser = true;
      policies = {
        DisableAppUpdate = true;
        DisableTelemetry = true;
      };
    };

    wayland.windowManager.hyprland.settings = {
      window_rule = [
        {
          match.title = "Picture-in-Picture";
          keep_aspect_ratio = true;
          content = "video";
          float = true;
          pin = true;
          size = [
            "monitor_w * 0.25"
            "monitor_h * 0.25"
          ];
          move = [
            "monitor_w * 0.75 - 16"
            "monitor_h * 0.75 - 16"
          ];
        }
      ];
    };
  };
}
