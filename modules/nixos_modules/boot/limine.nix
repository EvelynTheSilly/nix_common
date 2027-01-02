{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.limine = {...}: {
    boot.loader.systemd-boot.enable = false;
    boot.loader.grub.enable = false;
    boot.loader.efi.canTouchEfiVariables = false;
    boot.loader.limine.enable = true;
    boot.loader.limine.maxGenerations = 3;
  };
}
