{ inputs, ... }:
{
  flake.modules.nixos.base =
    { pkgs, ... }:
    {
      security.polkit.enable = true;
      environment.systemPackages = [
        inputs.rexia.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
