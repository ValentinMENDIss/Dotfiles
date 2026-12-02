{ config, lib, pkgs, ... }:
{
  services.calibre-web = {
    enable = true;
    group = "media";
    openFirewall = true;
    listen = {
      ip = "0.0.0.0";
      port = 8083;
    };
  };

  systemd.tmpfiles.rules = [
    "d /var/lib/calibre-library 0775 calibre-web media -"
  ];
  
  systemd.services.calibre-web.serviceConfig = {
    ReadWritePaths = [ "/var/lib/calibre-library" ];
  };
}
