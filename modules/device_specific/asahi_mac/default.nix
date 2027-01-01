{
  self,
  inputs,
  withSystem,
  ...
}: {
  flake.nixosConfigurations.asahi_mac = withSystem "aarch64-linux" ({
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
        self.nixosModules.asahi_mac_packages
        self.nixosModules.firefox
        self.nixosModules.ssh

        self.nixosModules.sddm

        self.nixosModules.niri

        self.nixosModules.limine_asahi

        # devices
        ./_hardware_configuration.nix
        self.nixosModules.apple_silicon
        self.nixosModules.audio
        self.nixosModules.bluetooth
        self.nixosModules.g502
        self.nixosModules.moonlander
        self.nixosModules.networking

        {
          nixpkgs.config.allowUnfree = true;
          nixpkgs.hostPlatform = "aarch64-linux";
          networking.hostName = "asahi_mac";
          nix.settings.experimental-features = ["nix-command" "flakes"];
          system.stateVersion = "27.05";
        }
      ];
    });
}
