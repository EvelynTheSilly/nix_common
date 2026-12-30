{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.sddm = {...}: {
    services.displayManager.sddm.enable = true;
    services.xserver.enable = true;
  };
}
