{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
	# CLI-Management Utilites
	vim
	git
	wget
	fastfetch
	iftop
	btop
	speedtest-cli
	podman-compose
	yazi
        
        # Minecraft console client 
        mcrcon
  ];
}
