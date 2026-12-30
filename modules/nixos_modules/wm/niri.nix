{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.niri = {
    self',
    pkgs,
    config,
    ...
  }: {
    environment.systemPackages = [pkgs.xwayland-satellite];
    programs.niri = {
      enable = true;
      package =
        if config.networking.hostName == "desktop"
        then self'.packages.niriDesktop
        else self'.packages.niri;
    };
  };
}
