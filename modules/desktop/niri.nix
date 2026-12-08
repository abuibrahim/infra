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
          layout.focus-ring.off = { };
          layout.gaps = 8;
        };
      };
    };
  };
}
