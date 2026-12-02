{ config, lib, pkgs, ... }:
{
  services.navidrome = {
    enable = true;
    openFirewall = true;

    settings = {
      Address = "0.0.0.0";
      MusicFolder = "/mnt/audio/music";

      # Uncomment this line ONLY if you need to change Transcoding Config, since else anybody can inject FFMPEG code, which is considered unsafe!
      #EnableTranscodingConfig = true;
    };

  };
 

}
