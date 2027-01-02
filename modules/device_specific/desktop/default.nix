{
  self,
  inputs,
  withSystem,
  ...
}: {
  flake.nixosConfigurations.desktop = withSystem "x86_64-linux" ({
    pkgs,
    self',
    ...
  }:
    inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit self';
      };

      modules = [
        self.nixosModules.user
        self.nixosModules.locale
        self.nixosModules.desktop_packages
        self.nixosModules.firefox
        self.nixosModules.steam
        self.nixosModules.ssh

        #self.nixosModules.sddm
        self.nixosModules.noctalia_greeter

        self.nixosModules.niri

        self.nixosModules.limine_secure_boot

        # devices
        ./_hardware_configuration.nix
        self.nixosModules.audio
        self.nixosModules.bluetooth
        self.nixosModules.g502
        self.nixosModules.moonlander
        self.nixosModules.networking
        self.nixosModules.nvidia

        {
          nixpkgs.config.allowUnfree = true;
          networking.hostName = "desktop";
          nix.settings.experimental-features = ["nix-command" "flakes"];
          system.stateVersion = "27.05";
        }
      ];
    });
}
