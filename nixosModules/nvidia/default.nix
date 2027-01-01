{
  config,
  pkgs,
  ...
}: {
  # Nvidia gtx1060 drivers
  hardware = {
    enableRedistributableFirmware = true;
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [egl-wayland nvidia-vaapi-driver];
    };
    nvidia = {
      open = false;
      modesetting.enable = true;
      powerManagement.enable = true;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.legacy_535;
    };
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "nvidia";
  services.xserver.videoDrivers = ["nvidia"];
}
