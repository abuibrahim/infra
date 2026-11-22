{ inputs, ... }:
{
  flake.modules.nixos.desktop = {
    imports = [ inputs.mandara.nixosModules.default ];

    programs.mandara = {
      enable = true;
      binaryCache.enable = true;
      greeter.enable = true;
    };
  };

  flake.modules.homeManager.desktop = {
    imports = [ inputs.mandara.homeManagerModules.default ];

    programs.mandara = {
      enable = true;
      systemd.enable = true;
    };
  };
}
