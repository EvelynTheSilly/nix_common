{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.apple_silicon = {...}: {
    imports = [
      inputs.asahi.nixosModules.apple-silicon-support
    ];

    hardware.asahi.enable = true;

    services.xserver.videoDrivers = ["fbdev"];
  };
}
