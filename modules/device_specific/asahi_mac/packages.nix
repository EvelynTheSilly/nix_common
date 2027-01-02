{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.asahi_mac_packages = {
    self',
    pkgs,
    ...
  }: {
    fonts.packages = [pkgs.nerd-fonts.hack];
    security.polkit.enable = true;
    environment.systemPackages =
      (with pkgs; [
        zed-editor
        tealdeer
        vesktop
        opencode
        unzip
        zip
        cloc
        bacon
        transmission_4-qt
        vlc
        libnotify
        cliphist
        wl-clipboard
        github-cli
        nil
        nixd
        alejandra
        telegram-desktop
        cava
        polkit_gnome
        btop
      ])
      ++ (with self'.packages; [
        helix
        hyfetch
        git
        nushell
        fastfetch
        alacritty
      ]);
  };
}
