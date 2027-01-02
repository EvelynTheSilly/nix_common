{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.swayfx = {
    self',
    pkgs,
    ...
  }: {
    environment.systemPackages = [pkgs.bibata-cursors];

    programs.sway = {
      enable = true;
      package = pkgs.swayfx;
      xwayland.enable = true;
    };

    environment.etc."sway/config".text = ''
      set $mod Mod4
      set $term ${pkgs.lib.getExe self'.packages.alacritty}
      set $browser ${pkgs.lib.getExe pkgs.firefox}
      set $noctalia ${pkgs.lib.getExe pkgs.noctalia}

      include /etc/sway/config.d/*

      default_border pixel 2
      gaps inner 16

      seat seat0 xcursor_theme Bibata-Modern-Ice 16


      input type:touchpad {
        natural_scroll disabled
      }

      # apps
      bindsym $mod+t exec $term
      bindsym $mod+b exec $browser
      bindsym $mod+d exec ${pkgs.lib.getExe pkgs.wofi} --show drun

      # window
      bindsym $mod+q kill
      bindsym $mod+f fullscreen
      bindsym $mod+Shift+space floating toggle
      bindsym $mod+Shift+c reload
      bindsym $mod+Shift+e exec swaymsg exit

      # navigation
      bindsym $mod+h focus left
      bindsym $mod+j focus down
      bindsym $mod+k focus up
      bindsym $mod+l focus right
      bindsym $mod+Left focus left
      bindsym $mod+Down focus down
      bindsym $mod+Up focus up
      bindsym $mod+Right focus right

      bindsym $mod+Shift+h move left
      bindsym $mod+Shift+j move down
      bindsym $mod+Shift+k move up
      bindsym $mod+Shift+l move right
      bindsym $mod+Shift+Left move left
      bindsym $mod+Shift+Down move down
      bindsym $mod+Shift+Up move up
      bindsym $mod+Shift+Right move right

      # workspaces
      bindsym $mod+1 workspace number 1
      bindsym $mod+2 workspace number 2
      bindsym $mod+3 workspace number 3
      bindsym $mod+4 workspace number 4
      bindsym $mod+5 workspace number 5
      bindsym $mod+Shift+1 move container to workspace number 1
      bindsym $mod+Shift+2 move container to workspace number 2
      bindsym $mod+Shift+3 move container to workspace number 3
      bindsym $mod+Shift+4 move container to workspace number 4
      bindsym $mod+Shift+5 move container to workspace number 5

      # autostart
      exec $noctalia -d
      exec $term
      exec $browser
    '';
  };
}
