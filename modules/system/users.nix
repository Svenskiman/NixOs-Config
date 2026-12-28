{ pkgs, ... }:

{
  users.users.svenski = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
    ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      tree
    ];
  };

  users.users.shrike = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
    ];
    shell = pkgs.zsh;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGtYOkzxdgWIBjhVF7ogd7JcAiFRR5pOtaez5Kq51ewC svenski@behemoth"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA/iX0teBiasmebntG6BLxynDH2TnA+kaqsJw6KOH/ae root@behemoth"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA+NUTCoKBmwZ5RPD/CQqFNmXNS53kAfMf6bFsT3h+RG benmiller@oryx"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGoivDpHZdLW9SK0orThQUjOfK+/osrJuTuVIumM2eHX svenski@beelzebub"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGNQ5b/Sf3aDRBHL9WXPiCPRHXMVDbtJmUZmo0fUjeMF root@beelzebub"
    ];
  };
}
