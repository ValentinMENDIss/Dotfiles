{ config, lib, pkgs, ... }:
{
  users.users.nextcloud.extraGroups = ["users"];

  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud33;

    hostName = "nextcloud.localhost"; 
    autoUpdateApps.enable = true;
    home = "/var/lib/nextcloud";

    # performant caching backend
    configureRedis = true;
    caching = {
      redis = true;
    };
    maxUploadSize = "50G";

    # error thrown unless specified
    settings = {
      default_phone_region = "DE";
      mail_smtpmode = "sendmail";
      mail_sendmailmode = "pipe";
      trusted_domains = [ "192.168.178.91" "100.111.199.66" ];
    };

    config = {
      adminuser = "mendi";
      adminpassFile = config.sops.secrets."nextcloud/adminpass".path;
      dbtype = "sqlite";
      dbuser = "nextcloud";
      dbname = "nextcloud";
    };
  };

  services.nginx.virtualHosts."${config.services.nextcloud.hostName}" = {
    listen = [
      { addr = "0.0.0.0"; port = 8080; }
    ];
  };
}
