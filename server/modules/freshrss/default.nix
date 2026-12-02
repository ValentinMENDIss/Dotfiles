{ config, lib, pkgs, ... }:
{
services.freshrss = {
  enable = true;
  api.enable = true;
  authType = "none";
  baseUrl = "http://192.168.178.91:8081";
  virtualHost = "192.168.178.91";
};

services.nginx.virtualHosts."192.168.178.91".listen = [
  { addr = "0.0.0.0"; port = 8081; }
];

}
