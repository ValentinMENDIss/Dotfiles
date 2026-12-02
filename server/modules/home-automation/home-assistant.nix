{ config, ... }:
{
 # services.home-assistant = {
 #   enable = true;
 #   config =  {
 #     default_config = {};
 #   };
 #   extraComponents = [
 #     # Components required to complete the onboarding
 #     "analytics"
 #     "google_translate"
 #     "met"
 #     "radio_browser"
 #     "shopping_list"
 #     # Recommended for fast zlib compression
 #     "isal"
 #     "zha"
 #   ];
 # };

  networking.firewall.allowedTCPPorts = [
    #config.services.home-assistant.config.http.server_port
    8123
  ];
  
  virtualisation.oci-containers = {
    backend = "podman";
    containers.homeassistant = {
      volumes = [ "home-assistant:/config" ];
      environment.TZ = "Europe/Berlin";
      # Note: The image will not be updated on rebuilds, unless the version label changes
      image = "ghcr.io/home-assistant/home-assistant:stable";
      extraOptions = [ 
        # Use the host network namespace for all sockets
        "--network=host"
        # Pass devices into the container, so Home Assistant can discover and make use of them
        "--device=/dev/ttyUSB0:/dev/ttyUSB0"
      ];
    };
  };

}
