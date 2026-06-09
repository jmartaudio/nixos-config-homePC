{
  pkgs,
  lib,
  ...
}:
{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;

    settings = pkgs.lib.importTOML ./starship.toml;
  };
  stylix.targets.starship.enable = lib.mkForce true;
  stylix.targets.starship.colors.enable = lib.mkForce true;
}
