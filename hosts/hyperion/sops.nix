{ config, ... }:

{
  # Server secrets
  sops = {
    defaultSopsFile = ./secrets.yaml;

    secrets = {
      minecraft_friends_rcon_password.owner = "shrike";
      valheim_server_password.owner = "shrike";
      palworld_server_password.owner = "shrike";
      palworld_admin_password.owner = "shrike";
    };

    # Needed if secrets file is not supported
    templates = {
      "palworld-da-bois.env" = {
        owner = "root";
        content = ''
          SERVER_PASSWORD=${config.sops.placeholder.palworld_server_password}
          ADMIN_PASSWORD=${config.sops.placeholder.palworld_admin_password}
        '';
      };
    };
  };
}
