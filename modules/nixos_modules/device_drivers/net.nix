{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.networking = {...}: {
    networking = {
      networkmanager.enable = true;
      networkmanager.dns = "none";
      nameservers = ["1.1.1.1"];
    };
  };
}
