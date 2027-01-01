{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.limine_asahi = {...}: {
    boot.loader.systemd-boot.enable = false;
    boot.loader.grub.enable = false;
    boot.loader.efi.canTouchEfiVariables = false;
    boot.loader.limine.enable = true;
  };
}
