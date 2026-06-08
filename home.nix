{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home.username = "jmart";
  home.homeDirectory = "/home/jmart";
  home.stateVersion = "26.05"; # Adjusted to currently active stable/unstable naming scheme

  imports = [
    ./modules/niri/default.nix
    ./modules/noctalia/default.nix
    ./modules/starship/default.nix
  ];

  # 🌟 Make sure these match the exact 'options' namespace inside your module files
  nixos.niri.enable = true;
  nixos.noctalia.enable = true;

  programs.firefox.enable = true;
  programs.firefox.configPath = "${config.xdg.configHome}/mozilla/firefox";
  programs.home-manager.enable = true;

  # Font configuration for the user space
  fonts.fontconfig.enable = true;
  fonts.fontconfig.defaultFonts = {
    serif = [ "Ubuntu Sans" ];
    sansSerif = [ "Ubuntu Sans" ];
    monospace = [ "JetBrainsMono Nerd Font" ];
  };

  home.packages = with pkgs; [
    swaybg
    ghostty
    alacritty
    swaylock
    mako
    swayidle
    pcmanfm
    noctalia-qs
    starship
    fzf
    zoxide

    # Fonts must be installed here in Home Manager
    nerd-fonts.jetbrains-mono
    ubuntu-sans
    cm_unicode
    corefonts
    unifont

    # Your customized Nixvim package from inputs
    inputs.nixvim.packages.${pkgs.system}.default
  ];

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initContent = ''
      eval "$(starship init zsh)";
      export EDITOR="nvim";
    '';

  };
}
