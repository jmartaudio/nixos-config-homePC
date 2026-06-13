{ ... }:

{
  fileSystems =
    let
      # Common mount options for security, safety, and auto-mounting
      commonOptions = [
        "x-systemd.automount" # Mount on-demand when accessed
        "noauto" # Don't mount at boot wait for access
        "nofail" # Don't freeze the boot process if NAS is down
        "x-systemd.idle-timeout=60" # Unmount after 60 seconds of inactivity
        "x-systemd.device-timeout=5s" # Give up quickly if network drops
        "noperm"
        "credentials=/etc/nixos/smb-secrets" # Path to your credentials
        "uid=1000" # Makes your primary user the owner
        "gid=100" # Sets the primary group (users)
        "file_mode=0777" # Read/write permissions for owner/group
        "dir_mode=0777"
      ];

      # NAS IP or Hostname variable
      nasIp = "//192.168.1.200"; # Replace with your actual NAS IP
    in
    {
      "/Volumes/Juno" = {
        device = "${nasIp}/Juno";
        fsType = "cifs";
        options = commonOptions;
      };
      "/Volumes/Jupiter" = {
        device = "${nasIp}/Jupiter";
        fsType = "cifs";
        options = commonOptions;
      };
      "/Volumes/SFX" = {
        device = "${nasIp}/SFX";
        fsType = "cifs";
        options = commonOptions;
      };
      "/Volumes/Vault" = {
        device = "${nasIp}/Vault";
        fsType = "cifs";
        options = commonOptions;
      };
      "/Volumes/Voyager" = {
        device = "${nasIp}/Voyager";
        fsType = "cifs";
        options = commonOptions;
      };
      "/Volumes/Voyager_2" = {
        device = "${nasIp}/Voyager_2";
        fsType = "cifs";
        options = commonOptions;
      };
    };
}
