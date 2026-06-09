{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:

with lib;

{
  imports = [ inputs.niri.homeModules.niri ];

  options.nixos.niri = {
    enable = mkEnableOption "Enable KDL-based Niri environment";
  };

  config = mkIf config.nixos.niri.enable {
    # 1. Enable the Niri application program
    programs.niri = {
      enable = true;
    };

    # 🌟 2. Move xdg out to the top level of the config block
    xdg.configFile."niri/config.kdl".source = ./config.kdl;
  };
}
