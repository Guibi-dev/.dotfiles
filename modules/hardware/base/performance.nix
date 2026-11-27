{ ... }: {
  config.hardware.base.nixos = {
    powerManagement.enable = true;
    services.tuned.enable = true;
    services.upower.enable = true;
  };
}
