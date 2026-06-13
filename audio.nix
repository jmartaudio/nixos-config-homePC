{ ... }:
{
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    # pulse.enable = true;
    wireplumber.enable = true;

    wireplumber.extraConfig."10-fix-matisse-input" = {
      "monitor.alsa.rules" = [
        {
          matches = [
            { "node.name" = "~alsa_input.pci-0000_.*.analog-stereo"; }
            { "device.name" = "~alsa_card.pci-0000_.*"; }
          ];
          actions = {
            update-props = {
              "device.profile" = "pro-audio";
              "node.disabled" = false;
              "node.passive" = false;
              "audio.rate" = 48000;
              "node.rate" = "1/48000";
            };
          };
        }
      ];
    };
  };
}
