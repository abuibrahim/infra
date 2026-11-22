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
    { lib, osConfig, ... }:
    {
      imports = [ inputs.rex.homeManagerModules.default ];

      programs.rex.enable = true;
      services.rex.enable = true;
      programs.ssh.enable = true;
      programs.ssh.enableDefaultConfig = false;

      programs.zsh.initContent = ''
        source <(${lib.getExe osConfig.services.rex.package} completion zsh)
      '';
    };
}
