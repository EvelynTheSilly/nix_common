{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.nvidia = {config, ...}: {
    nixpkgs.config.allowUnfree = true;
    # Enable OpenGL
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };

    # Load nvidia driver for Xorg
    services.xserver.videoDrivers = ["nvidia"];
    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      open = false;
      nvidiaSettings = true;
      #Beta nvidia driver, use stable for latest stable
      package = config.boot.kernelPackages.nvidiaPackages.beta;
    };
  };
}
