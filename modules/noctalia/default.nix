{
  config,
  lib,
  inputs,
  ...
}:

with lib;

{
  imports = [ inputs.noctalia.homeModules.default ];

  # 2. Declare your options
  options.nixos.noctalia = {
    enable = mkEnableOption "Enable Noctalia Shell";
  };

  config = mkIf config.nixos.noctalia.enable {
    programs.noctalia-shell = {
      enable = true;

      # Read and parse the JSON file automatically into a Nix attribute set
      settings = builtins.fromJSON (builtins.readFile ./settings.json);
    };
  };
}
