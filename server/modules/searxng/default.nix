{ config, lib, pkgs, ... }:
{
  services.searx = {
    enable = true;
    redisCreateLocally = true;
    settings = {
      server = {
        bind_address = "0.0.0.0";
        port = "2801";
        secret_key = config.sops.secrets."searx/secret_key".path;
      };
      use_default_settings = {
        engines = {
          remove = [ "wikidata" ];
        };
      };
    };
  };

}
