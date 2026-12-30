{
  flake.modules = {
    nixos.desktop = {
      programs.niri.enable = true;
    };

    homeManager.desktop = { config, ... }: {
      wayland.windowManager.niri = {
        enable = true;
        package = null;
        systemd.enable = false;
        xwaylandSatellitePackage = null;
        portalPackage = null;
        settings = {
          prefer-no-csd = { };
          hotkey-overlay.skip-at-startup = { };
          _children = [
            { include._args = [ "${config.home.homeDirectory}/.config/mandara/generated/niri.kdl" ]; }
          ];
          input.keyboard.xkb.layout = "us,us";
          input.keyboard.xkb.variant = ",dvorak";
          layout.focus-ring.off = { };
          layout.gaps = 8;

          binds = {
            "Mod+Return" = {
              _props.hotkey-overlay-title = "Open a Terminal";
              spawn = [ "rex-rune" ];
            };
            "Mod+Q".close-window = { };
            "Mod+O".toggle-overview = { };
            "Mod+Tab".focus-workspace-previous = { };

            "Mod+H".focus-column-left = { };
            "Mod+J".focus-window-or-workspace-down = { };
            "Mod+K".focus-window-or-workspace-up = { };
            "Mod+L".focus-column-right = { };

            "Mod+Shift+H".move-column-left = { };
            "Mod+Shift+J".move-window-down-or-to-workspace-down = { };
            "Mod+Shift+K".move-window-up-or-to-workspace-up = { };
            "Mod+Shift+L".move-column-right = { };

            "Mod+Home".focus-column-first = { };
            "Mod+End".focus-column-last = { };
            "Mod+Shift+Home".move-column-to-first = { };
            "Mod+Shift+End".move-column-to-last = { };

            "Mod+1".focus-workspace = [ 1 ];
            "Mod+2".focus-workspace = [ 2 ];
            "Mod+3".focus-workspace = [ 3 ];
            "Mod+4".focus-workspace = [ 4 ];
            "Mod+5".focus-workspace = [ 5 ];
            "Mod+6".focus-workspace = [ 6 ];
            "Mod+7".focus-workspace = [ 7 ];
            "Mod+8".focus-workspace = [ 8 ];
            "Mod+9".focus-workspace = [ 9 ];

            "Mod+Shift+1".move-column-to-workspace = [ 1 ];
            "Mod+Shift+2".move-column-to-workspace = [ 2 ];
            "Mod+Shift+3".move-column-to-workspace = [ 3 ];
            "Mod+Shift+4".move-column-to-workspace = [ 4 ];
            "Mod+Shift+5".move-column-to-workspace = [ 5 ];
            "Mod+Shift+6".move-column-to-workspace = [ 6 ];
            "Mod+Shift+7".move-column-to-workspace = [ 7 ];
            "Mod+Shift+8".move-column-to-workspace = [ 8 ];
            "Mod+Shift+9".move-column-to-workspace = [ 9 ];

            "Mod+Comma".consume-window-into-column = { };
            "Mod+Period".expel-window-from-column = { };

            "Mod+R".switch-preset-column-width = { };
            "Mod+F".maximize-column = { };
            "Mod+Shift+F".fullscreen-window = { };
            "Mod+C".center-column = { };

            "Mod+Minus".set-column-width = [ "-10%" ];
            "Mod+Equal".set-column-width = [ "+10%" ];
            "Mod+Shift+Minus".set-window-height = [ "-10%" ];
            "Mod+Shift+Equal".set-window-height = [ "+10%" ];
            "Mod+I".switch-layout = [ "next" ];
            "Mod+G".switch-layout = [ "next" ];
          };
        };
      };
    };
  };
}
