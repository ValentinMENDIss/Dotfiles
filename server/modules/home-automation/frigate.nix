{ config, pkgs, ... }:
{	
	environment.systemPackages = with pkgs; [
  	  v4l-utils
  	  ffmpeg
	];

	services.go2rtc = {
  	  enable = true;
  	  settings = {
    	    streams.logitech_c920 =
      	      "ffmpeg:device?video=/dev/video0&input_format=mjpeg&video_size=1280x720&framerate=15#video=h264";

    	    rtsp.listen = "127.0.0.1:8554";
    	    api.listen = "127.0.0.1:1984";
  	  };
	};

	services.frigate = {
	  enable = true;
	  hostname = "localhost";
	  vaapiDriver = "i965"; 

	  settings = {
	    detectors = {
	      owl = { type = "cpu"; };
	    };

	    cameras = {
	      logitech_c920 = {
		ffmpeg = {
		  inputs = [
		    {
		      # Point Frigate to the local go2rtc internal loopback stream
		      path = "rtsp://127.0.0.1:8554/logitech_c920"; 
		      input_args = "preset-rtsp-restream";
		      roles = [ "detect" "record" ];
		    }
		  ];
		};
		
		# Ensure these dimensions match the "video_size" declared above in go2rtc
		detect = {
		  enabled = true;
		  width = 1280;
		  height = 720;
		  fps = 5; 
		};
		
		record = {
		  enabled = true;
		  retain = { days = 3; };
		};
	      };
	    };

	    mqtt = { enabled = false; };
	  };
	};
  services.nginx.virtualHosts."localhost" = {
    listen = [ { addr = "0.0.0.0"; port = 8125; } ];

    addSSL = false;
    forceSSL = false;
  };

  networking.firewall.allowedTCPPorts = [ 8125 1984 ];

  systemd.services.frigate.serviceConfig.SupplementaryGroups = [ "render" "video" ];

  systemd.services.go2rtc.serviceConfig.SupplementaryGroups = [ "video" ];

}
