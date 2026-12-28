{ pkgs, ... }:

let
  hyperionTailscaleIP = "100.75.168.106";
in

{
  programs.fuse.userAllowOther = true;
  environment.systemPackages = [ pkgs.sshfs ];
  boot.supportedFilesystems."fuse.sshfs" = true;

  programs.ssh.knownHosts = {
    hyperion = {
      hostNames = [ hyperionTailscaleIP ];
      publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIC1vrrT4UsHH3OW4b02OvnOGViV5dkiPxKJ9yePIGejY";
    };
  };

  fileSystems = {
    # Mount server drive
    "/mnt/hyperion" = {
      device = "shrike@${hyperionTailscaleIP}:/home/shrike";
      fsType = "fuse.sshfs";
      options = [
        "_netdev"
        "x-systemd.automount"
        "x-systemd.idle-timeout=600"
        "allow_other"
        "default_permissions"
        "IdentityFile=/root/.ssh/id_ed25519_hyperion"
        "reconnect"
        "ServerAliveInterval=15"
        "idmap=user"
        "uid=1000"
        "gid=100"
      ];
    };
  };
}
