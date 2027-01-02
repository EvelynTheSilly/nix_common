{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.desktop_packages = {
    self',
    pkgs,
    ...
  }: {
    fonts.packages = [pkgs.nerd-fonts.hack];
    security.polkit.enable = true;
    environment.systemPackages =
      (with pkgs; [
        tealdeer
        libreoffice
        vesktop
        opencode
        unzip
        zip
        cloc
        lutris
        bacon
        bottles
        transmission_4-qt
        tor-browser
        vlc
        libnotify
        cliphist
        wl-clipboard
        github-cli
        nil
        nixd
        obs-studio
        alejandra
        prismlauncher
        telegram-desktop
        cava
        polkit_gnome
        zed-editor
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
