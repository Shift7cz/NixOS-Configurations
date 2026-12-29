# Template: copy to user-configuration.nix and fill in your own details.
# Add your SSH key, password login over SSH is turned off.
{ pkgs, ... }:

{
	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users."youruser" = {
  		isNormalUser = true;
    		description = "Your Name";
		extraGroups = [ "networkmanager" "wheel" "input"];
		packages = with pkgs; [];
		openssh.authorizedKeys.keys = [
			# "ssh-ed25519 AAAA... you@yourcomputer"
		];
	};

	# Users allowed to log in over SSH
	services.openssh.settings.AllowUsers = [ "youruser" ];
}
