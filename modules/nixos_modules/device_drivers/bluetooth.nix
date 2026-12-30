{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.bluetooth = {...}: {
    services.blueman.enable = true;
    hardware.bluetooth.enable = true;
    hardware.bluetooth.powerOnBoot = true;
  };
}
