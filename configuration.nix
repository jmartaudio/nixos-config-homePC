{
  pkgs,
  lib,
  config,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./locales.nix
    ./audio.nix
    ./gaming.nix
    ./nas.nix
  ];

  # Bootloader.
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/nvme0n1";
  boot.loader.grub.useOSProber = true;
  # Use provided UUIDs instead of blkid probing (required for btrfs subvolumes)
  boot.loader.grub.fsIdentifier = "provided";

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Enable networking
  networking.networkmanager.enable = true;

  programs.zsh.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."jmart" = {
    isNormalUser = true;
    description = "Jason Martinez";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  services.printing.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    xwayland-satellite
    ffmpeg
    alsa-plugins
    alsa-utils
    cifs-utils
  ];

  environment.variables = {
    BMD_RESOLVE_LUT_DIR = "/home/jmart/.local/share/LUTs";
  };

  programs.xwayland.enable = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [
      21116
      21117
      21118
      21119
    ];
    allowedUDPPorts = [ 21116 ];
  };
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Hardware & Services
  hardware.bluetooth.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Security & Keyring
  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.swaylock = { };

  # Enable OpenGL and hardware acceleration
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Enable NVIDIA drivers
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true;
    # Use the proprietary driver (required for CUDA)
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  # Greetd Configuration (Launches Niri system-wide)
  programs.niri.enable = true;
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        # Best practice: use the system package binary path
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
        user = "greeter"; # The login interface runs as its own secure user
      };
    };
  };

  services.tailscale.enable = true;

  systemd.user.services.niri.enableDefaultPath = false;

  stylix.enable = true;
  stylix.base16Scheme = lib.mkForce "${pkgs.base16-schemes}/share/themes/ayu-dark.yaml";
  stylix.image = ./wallpapers/blackhole.jpg;

  stylix.fonts = {
    serif = {
      package = pkgs.dejavu_fonts;
      name = "Ubuntu Sans";
    };

    sansSerif = {
      package = pkgs.dejavu_fonts;
      name = "Ubuntu Sans";
    };

    monospace = {
      package = pkgs.dejavu_fonts;
      name = "JetBrainsMono Nerd Font";
    };

    emoji = {
      package = pkgs.noto-fonts-color-emoji;
      name = "Noto Color Emoji";
    };
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  system.stateVersion = "26.05";

}
