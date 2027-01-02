{
  self,
  inputs,
  withSystem,
  ...
}: {
  flake.nixosConfigurations.asahimac = withSystem "aarch64-linux" ({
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

        self.nixosModules.swayfx

        self.nixosModules.limine

        # devices
        ./_hardware_configuration.nix
        self.nixosModules.apple_silicon
        self.nixosModules.audio
        self.nixosModules.bluetooth   
        self.nixosModules.networking

        {
          nixpkgs.config.allowUnfree = true;
          nixpkgs.hostPlatform = "aarch64-linux";
          networking.hostName = "asahimac";
          nix.settings.experimental-features = ["nix-command" "flakes"];
          system.stateVersion = "27.05";
        }
      ];
    });
}
