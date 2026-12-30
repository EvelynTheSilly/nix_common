{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.user = {...}: {
    users.users.evelyn = {
      isNormalUser = true;
      extraGroups = [
        "wheel"
        "networkmanager"
        "audio"
        "pipewire"
        "plugdev"
      ];
    };
  };
}
