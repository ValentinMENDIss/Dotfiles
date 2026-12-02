{ pkgs, inputs, config, lib, ... }:
let
  fetchMod = { url, hash }:
    pkgs.fetchurl {
      inherit url hash;
    };
  cfg = config.myServices.minecraft-server;
in
{
  imports = [ inputs.nix-minecraft.nixosModules.minecraft-servers ];

  options.myServices.minecraft-server = {
    enable = lib.mkEnableOption "enable the minecraft server";

    voiceHost = lib.mkOption {
      type = lib.types.str;
      description = "Public domain or IP address for voice chat";
    };
  };

  config = lib.mkIf cfg.enable {
  	nixpkgs.overlays = [ inputs.nix-minecraft.overlay ];
	  services.minecraft-servers = {
	    enable = true;
	    eula = true;
	    openFirewall = true;

	    environmentFile = config.sops.templates."minecraft.env".path;

	    dataDir = "/var/lib/minecraft";

	    servers = {
	      school-smp = {
		enable = true;

		whitelist = {
		  # To get get user's UUID run following command: `curl https://api.mojang.com/users/profiles/minecraft/_MENDIss` + convert the UUID to this format(i.e. add dashes): 8-4-4-4-12
		};

		package = pkgs.fabricServers.fabric-26_3.override { loaderVersion = "0.19.5";jre_headless = pkgs.openjdk25_headless; };

		    symlinks = {
	      "mods/fabricapi.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/P7dR8mSH/versions/bNnaTiuM/fabric-api-0.161.0%2B26.3.jar";
		hash = "sha256-hvFheKPOzIh6haTP6aedkvpzQdjzm1lRpNatgAq2V6Y=";
	      };

	      "mods/lithium.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/gvQqBUqZ/versions/WXHRsMRl/lithium-fabric-0.26.1%2Bmc26.3.jar";
		hash = "sha256-NOXhl8QNo3L2dQDtSWuyGT2RR8EtUPmI4EpRMgXRgBU=";
	      };

	      "mods/ferritecore.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/uXXizFIs/versions/d5ddUdiB/ferritecore-9.0.0-fabric.jar";
		hash = "sha256-ITlmxy7ZZ6zHOSvrKKhm+6MB/1a5l2wueAHC233mvyI=";
	      };

	      "mods/modernfix.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/TjSm1wrD/versions/iKbywnU7/modernfix-5.27.20-build.1.jar";
		hash = "sha256-wY7N/M9UcBlcPqDrM1BgeEJMBg7XSbXq2nNibEDOEE0=";
	      };

	      "mods/c2me.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/VSNURh3q/versions/XgxQ7H1c/c2me-fabric-mc26.3-0.4.2-alpha.0.85.jar";
		hash = "sha256-Z72/JLNzxaDeXYJvM4Hk3CUvA1C4OPRLUDg82HKBHdI=";
	      };

	      "mods/vmp.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/wnEe9KBa/versions/2TFDVjDf/vmp-fabric-mc26.3-0.2.0%2Bbeta.7.238-all.jar";
		hash = "sha256-zTbSlDRYBC574dGsBOUMInWgGnE8qJG9RSlOkiVomgo=";
	      };

	      "mods/servercore.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/4WWQxlQP/versions/LCG1Bm84/servercore-fabric-1.5.20%2B26.3.jar";
		hash = "sha256-YvunwseRW3P2ivnPo6YWRz3ViGXcXCE7Rt3WeLGqkGU=";
	      };

	      "mods/scalablelux.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/Ps1zyz6x/versions/g4eqNSKd/ScalableLux-fabric-mc26.3-0.3.0-alpha.0.6-all.jar";
		hash = "sha256-6RN6BP3vyk/R9HQKs9xhlLXqfBVFbGaRN2uRAFOFOik=";
	      };

	      "mods/clumps.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/Wnxd13zP/versions/J4I1wxJZ/Clumps-fabric-26.3-26.3.2.jar";
		hash = "sha256-jHKxUFoRrZPtGbWpFOtqA22pLrMj1Y2iiL7zbBntdiQ=";
	      };

	      "mods/chunky.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/fALzjamp/versions/4Eotm6ov/Chunky-Fabric-1.5.3.jar";
		hash = "sha256-7N/FWg9n8+xvQIUGh2FclBriJr2I9OBhiKeyaP09qUI=";
	      };

	      "mods/voicechat.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/9eGKb6K1/versions/3fRw6NfP/voicechat-fabric-2.6.23%2B26.3.jar";
		hash = "sha256-MYIwmEueduE+KLjbFI9/5NqfVRSjE0LokmDeJ8R7Tt0=";
	      };

	      "mods/dungeonsandtavernspillageroutpost.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/QIt10I7z/versions/f2s0UqkH/dungeons-and-taverns-pillager-outpost-overhaul-3.4.1.jar";
		hash = "sha256-h/gb7pk/bYCPQfmHtes8KstrOqz4AsYREpZbplhs1X8=";
	      };

	      "mods/antixray.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/O3VQnhG2/versions/tBSF6r1U/MinerTrack-2.1.1.2%2Bfabric.jar";
		hash = "sha256-wFqef61yyDXomOXYIaOdQlbSwNnffbDtKLa0asX253Q=";
	      };

	      "mods/antifreecam.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/JMNKy9uH/versions/GQTdmnFb/antifreecam-evolved-1.2.1%2Bmc26.3.jar";
		hash = "sha256-ADe3+UEZnLA916s9HSMsfJn/8b1ZjcPo0hWDUXKqqsk=";
	      };

	      "mods/noportals.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/PL5F9WAX/versions/REa8H1vX/NoDim-1.3.1.jar";
		hash = "sha256-7v5VLxKHQwuEPBxYhvdiOwbk1Ct5fhnYwXp8s/hCiHU=";
	      };

	      "mods/shulkerboxtooltip.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/2M01OLQq/versions/Cj9VEeGt/shulkerboxtooltip-fabric-5.4.2%2B26.3.jar";
		hash = "sha256-W/PDpZMVSAEiqRDtIcp39Z9CqF1NMedcOkxw5xEDRgE=";
	      };

	      "mods/playersdropheads.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/NU7qMnLN/versions/qqNC1aXl/players-drop-heads-1.1.0.jar";
		hash = "sha256-k+QWsyQin00Q2bXjJWDgg/T9HX9VT9gklt3yvfE5iog=";
	      };

	      "mods/fallingtree.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/Fb4jn8m6/versions/t8SGwbWX/FallingTree-26.3-25.jar";
		hash = "sha256-vLX9NPHhF+rNr3lQfS9epwg3JOtQ2DSrESHZQWXjYRE=";
	      };

	      "mods/graves.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/yn9u3ypm/versions/r9hY06vQ/graves-3.13.0%2B26.3.jar";
		hash = "sha256-jfPxiOFRHr9p/8cgBZs1CL7f8b0uh/EwV5icCWs+0zs=";
	      };

	      "mods/polymer.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/xGdtZczs/versions/REBDssAz/polymer-bundled-0.18.2%2B26.3.jar";
		hash = "sha256-PXkxjoIC0Oh68wjX8jIiBxTl8UCdBsI9t3SHfsbzhI8=";
	      };

	      "mods/luckperms.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/Vebnzrzj/versions/DzQPkkXY/LuckPerms-Fabric-5.5.85.jar";
		hash = "sha256-GFmPy5WoP2cj2LxoqQVQDtXsrJLpkJzh8lQJzevi30k=";
	      };

	      "mods/carryOn.jar" = fetchMod {
		url = "https://cdn.modrinth.com/data/joEfVgkn/versions/6kJQXHUF/carryon-fabric-26.3-2.12.0.jar";
		hash = "sha256-NFtgPU2y0UFYndVzmqzUSMf0Dei3i9Kl4IKhuPT/9Ls=";
	      };
	    };

		files = {
		  # Specify the exact subpath inside the server directory
		  "config/voicechat/voicechat-server.properties" = {
		    # Tell Nix to format the value as a Java properties file
		    format = pkgs.formats.javaProperties { };
	      
		    value = {
		      port = "24454";
		      bind_address = "*";
		      voice_host = "@VOICE_HOST@";
		    };
		  };

		  "config/universal-graves/config.json" = ./config/universal-graves/config.json;
		};

		serverProperties = {
		  server-port = 25565;
		  difficulty = 3;
		  gamemode = 0;
		  max-players = 20;
		  motd = "SMP Server - Yippee!";
		  white-list = true;
		  allow-cheats = false;
		  view-distance = 12;

		  enable-rcon = true;
		  "rcon.port" = 25575;
		  "rcon.password" = "@RCON_PASSWORD@";
	      
		  # CRITICAL: Bind RCON strictly to localhost
		  "rcon.ip" = "127.0.0.1";
		};

		jvmOpts = [ 
		  "-Xms11G"
		  "-Xmx11G"
		  "-XX:+UseG1GC"
		  "-XX:+ParallelRefProcEnabled"
		  "-XX:MaxGCPauseMillis=200"
		  "-XX:+UnlockExperimentalVMOptions"
		  "-XX:+DisableExplicitGC"
		  "-XX:+AlwaysPreTouch"
		  "-XX:G1NewSizePercent=30"
		  "-XX:G1MaxNewSizePercent=40"
		  "-XX:G1HeapRegionSize=8M"
		  "-XX:G1ReservePercent=20"
		  "-XX:G1HeapWastePercent=5"
		  "-XX:G1MixedGCCountTarget=4"
		  "-XX:InitiatingHeapOccupancyPercent=15"
		  "-XX:G1MixedGCLiveThresholdPercent=90"
		  "-XX:G1RSetUpdatingPauseTimePercent=5"
		  "-XX:SurvivorRatio=32"
		  "-XX:MaxTenuringThreshold=1"
		  "-XX:+PerfDisableSharedMem"
		  "-Djline.terminal=jline.UnsupportedTerminal"
		];
	      }; 
	    };
	  };

	
	  virtualisation.oci-containers = {
	    backend = "podman";
	    containers = {
	      PlayIt = {
	        autoStart = true;
	        image = "ghcr.io/playit-cloud/playit-agent:0.17";
	        extraOptions = [ "--network=host" ]; # Allows playit to see the host's ports
	        environmentFiles = [ config.sops.templates."minecraft-playit.env".path ];
	      };
	    };
	  };
  };
}
