{ config, lib, pkgs, ... }:
{
  imports = 
    [ 
      ./nextcloud/default.nix
      ./minecraft-server/default.nix
      ./navidrome-music/default.nix
      ./radicale/default.nix
      ./searxng/default.nix
      ./freshrss/default.nix
      ./calibre-web/default.nix
      ./home-automation/default.nix
      ./configuration/default.nix
    ];

  services.tailscale.enable = true;
  myServices.minecraft-server = {
    enable = false;
    voiceHost = config.sops.placeholder."minecraft/voice_host";
  };
}
