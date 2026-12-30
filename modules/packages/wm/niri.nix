{inputs, ...}: {
  imports = [inputs.flake-parts.flakeModules.nixpkgs];
  perSystem = {
    pkgs,
    self',
    ...
  }: let
    workspaceNames = map toString (pkgs.lib.range 1 5);

    settings = {
      workspaces = pkgs.lib.genAttrs workspaceNames (_: {});
      binds =
        {
          # apps
          "Mod+T".spawn-sh = "${pkgs.lib.getExe self'.packages.alacritty}";
          "Mod+B".spawn-sh = "${pkgs.lib.getExe pkgs.firefox}";
          "Mod+D".spawn-sh = "${pkgs.lib.getExe pkgs.wofi} --show drun";
          "Mod+V".spawn-sh = "${pkgs.lib.getExe pkgs.cliphist} list | ${pkgs.lib.getExe pkgs.wofi} -S dmenu -d | ${pkgs.lib.getExe pkgs.cliphist} decode | ${pkgs.lib.getExe' pkgs.wl-clipboard "wl-copy"}";

          "Mod+S".screenshot = _: {};
          "Mod+Ctrl+S".screenshot-screen = _: {};
          "Mod+Shift+S".screenshot-window = _: {};

          "Mod+Q" = _: {
            props.repeat = false;
            content.close-window = _: {};
          };
          "Mod+W".toggle-column-tabbed-display = _: {};
          "Mod+F".toggle-window-floating = _: {};
          "Mod+Ctrl+F".maximize-column = _: {};
          "Mod+Shift+F".fullscreen-window = _: {};

          # nav
          "Mod+H".focus-column-or-monitor-left = _: {};
          "Mod+J".focus-window-down = _: {};
          "Mod+K".focus-window-up = _: {};
          "Mod+L".focus-column-or-monitor-right = _: {};

          "Mod+Shift+H".consume-or-expel-window-left = _: {};
          "Mod+Shift+J".move-window-down = _: {};
          "Mod+Shift+K".move-window-up = _: {};
          "Mod+Shift+L".consume-or-expel-window-right = _: {};

          "Mod+Shift+Left".focus-monitor-left = _: {};
          "Mod+Shift+Right".focus-monitor-right = _: {};

          "Mod+Left".move-workspace-to-monitor-left = _: {};
          "Mod+Right".move-workspace-to-monitor-right = _: {};

          # misc
          "Mod+O".toggle-overview = _: {};
        }
        // builtins.listToAttrs (
          map (name: {
            name = "Mod+Shift+${name}";
            value = _: {
              content.move-window-to-workspace = [name {focus = false;}];
            };
          })
          workspaceNames
        )
        // builtins.listToAttrs (
          map (name: {
            name = "Mod+${name}";
            value = {
              focus-workspace = name;
            };
          })
          workspaceNames
        );
      input = {
        keyboard.xkb = {
          layout = "us,ru";
          options = "grp:win_space_toggle,compose:ralt,ctrl:nocaps";
        };
        warp-mouse-to-focus = _: {};
        focus-follows-mouse = _: {};
      };
      layout = {
        gaps = 16;
        center-focused-column = "never";
        focus-ring.off = _: {};

        border = {
          width = 2;
          active-color = "4b0082";
          inactive-color = "505050";
          urgent-color = "9b0000";
        };
      };

      spawn-at-startup = [
        [
          "${pkgs.lib.getExe' pkgs.wl-clipboard "wl-paste"}"
          "--type"
          "text"
          "--watch"
          "${pkgs.lib.getExe pkgs.cliphist}"
          "store"
        ]
        [
          "${pkgs.lib.getExe' pkgs.wl-clipboard "wl-paste"}"
          "--type"
          "image"
          "--watch"
          "${pkgs.lib.getExe pkgs.cliphist}"
          "store"
        ]
        ["${pkgs.lib.getExe pkgs.noctalia}" "-d"]
        "${pkgs.lib.getExe self'.packages.alacritty}"
        "${pkgs.lib.getExe pkgs.vesktop}"
        "${pkgs.lib.getExe pkgs.firefox}"
        "${pkgs.lib.getExe pkgs.steam}"
        "${pkgs.lib.getExe pkgs.prismlauncher}"
      ];
      prefer-no-csd = _: {};
      # screenshow-path = null;
    };

    desktopMonitorWorkspaces = {
      "1" = {open-on-output = "DP-1";};
      "2" = {open-on-output = "DP-3";};
      "3" = {open-on-output = "DP-2";};
      "4" = {open-on-output = "DP-1";};
      "5" = {open-on-output = "DP-1";};
    };

    desktopDisplays = {
      outputs = {
        "DP-1" = {
          mode = "3440x1440@165.001";
          position = _: {
            props = {
              x = 0;
              y = 0;
            };
          };
          scale = 1;
        };
        "DP-3" = {
          mode = "3840x2160@60";
          position = _: {
            props = {
              x = 3440;
              y = -1200;
            };
          };
          scale = 1;
          transform = "90";
        };
        "DP-2" = {
          mode = "1920x1080@119.982";
          position = _: {
            props = {
              x = 5600;
              y = 0;
            };
          };
          scale = 1;
        };
      };
    };
  in {
    packages.niri = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
      package = pkgs.niri;
      settings = settings;
    };
    packages.niriDesktop = inputs.wrapper-modules.wrappers.niri.wrap {
      inherit pkgs;
      package = pkgs.niri;
      settings =
        settings
        // desktopDisplays
        // {
          workspaces = settings.workspaces // desktopMonitorWorkspaces;
        };
    };
  };
}
