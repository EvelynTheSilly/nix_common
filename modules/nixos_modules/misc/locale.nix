{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.locale = {...}: {
    # im brittish (tragic)

    time.timeZone = "Europe/London";
    services.xserver.xkb.layout = "us";
  };
}
