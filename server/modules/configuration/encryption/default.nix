{ pkgs, inputs, config, ... }:

{
  environment.systemPackages = with pkgs; [
    age
  ];

  imports = [
    inputs.sops-nix.nixosModules.sops
  ];

  sops.defaultSopsFile = ./../../../secrets/secrets.yaml;
  sops.defaultSopsFormat = "yaml";
  
  # Private key
  sops.age.keyFile = "/var/lib/sops-nix/key.txt";

  sops.secrets = {
    "nextcloud/adminpass" = {
      owner = "nextcloud";
    };

    "pihole/apipass" = { };

    "minecraft/rcon_password" = { };
    "minecraft/voice_host" = { };
    "minecraft/playit/secret_key" = { };

    "searx/secret_key" = { };
  };
  
  sops.templates = {
    "pihole.env".content = ''
      FTLCONF_webserver_api_password=${config.sops.placeholder."pihole/apipass"}
    '';

    "minecraft.env".content = ''
      RCON_PASSWORD=${config.sops.placeholder."minecraft/rcon_password"}
      VOICE_HOST=${config.sops.placeholder."minecraft/voice_host"}
    '';
    "minecraft-playit.env".content = ''
      SECRET_KEY=${config.sops.placeholder."minecraft/playit/secret_key"}
    '';
  };
}
