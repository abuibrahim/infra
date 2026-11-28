{ inputs, ... }:
{
  flake.modules.nixos.base = {
    imports = [ inputs.rex.nixosModules.default ];

    services.rex.loginServer = {
      enable = true;
      tailscaleServe.enable = true;
      accounts.abdurrahman.principals = [ "tailscale:ruslan@babayev.com" ];
    };
  };

  flake.modules.homeManager.base =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.rex.homeManagerModules.default ];

      programs.rex.enable = true;
      services.rex.enable = pkgs.stdenv.hostPlatform.isLinux;
      programs.ssh.enable = true;
      programs.ssh.enableDefaultConfig = false;

      programs.zsh.initContent = ''
        source <(${lib.getExe config.programs.rex.package} completion zsh)
      '';
    };
}
