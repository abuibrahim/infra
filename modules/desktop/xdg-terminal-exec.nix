{
  flake.modules.homeManager.desktop = {
    xdg.terminal-exec = {
      enable = true;
      settings.default = [ "dev.shuv.rex-rune.desktop" ];
    };
  };
}
