{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.g502 = {...}: {
    services.ratbagd.enable = true;
  };
}
