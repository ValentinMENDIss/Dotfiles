{ config, lib, pkgs, ... }:
{
  services.radicale = {
    enable = true;
    settings = {
      server.hosts = [ "0.0.0.0:5232" ];
      auth = {
        type = "htpasswd";
	# To generate the htpasswd file: sudo nix-shell -p apacheHttpd --run "htpasswd -B -c /etc/radicale/radicale_users <desired-username>"
        htpasswd_filename = "/etc/radicale/radicale_users";
        # hash function used for passwords. May be `plain` if you don't want to hash the passwords
        htpasswd_encryption = "bcrypt";
      };
    };
  };

}
