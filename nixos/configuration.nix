# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

let
	unstable = import <nixos-unstable> {
		config = config.nixpkgs.config;
	};
in
{
imports =
	[ # Include the results of the hardware scan.
      		./hardware-configuration.nix
	];

  	# Use the systemd-boot EFI boot loader.
  	boot.loader.systemd-boot.enable = true;
  	boot.loader.efi.canTouchEfiVariables = true;

  	# Use latest kernel.
  	boot.kernelPackages = pkgs.linuxPackages_latest;

  	networking.hostName = "nixos"; # Define your hostname.
  	# networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  	# Configure network proxy if necessary
  	# networking.proxy.default = "http://user:password@proxy:port/";
  	# networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  	# Enable networking
  	networking.networkmanager.enable = true;

  	# Set your time zone.
  	time.timeZone = "Europe/Prague";

  	# Select internationalisation properties.
  	i18n.defaultLocale = "en_US.UTF-8";

	i18n.extraLocaleSettings = {
    		LC_ADDRESS = "cs_CZ.UTF-8";
    		LC_IDENTIFICATION = "cs_CZ.UTF-8";
    		LC_MEASUREMENT = "cs_CZ.UTF-8";
    		LC_MONETARY = "cs_CZ.UTF-8";
    		LC_NAME = "cs_CZ.UTF-8";
    		LC_NUMERIC = "cs_CZ.UTF-8";
    		LC_PAPER = "cs_CZ.UTF-8";
    		LC_TELEPHONE = "cs_CZ.UTF-8";
    		LC_TIME = "en_US.UTF-8";
	};

	# Configure keymap in X11
	services.xserver.xkb = {
    		layout = "us";
    		variant = "";
	};
	
	# Greeter
	services.greetd = {
		enable = true;
		settings = {
			default_session = {
				command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd start-hyprland";
				user = "greeter";
			};
		};
	};

	security.rtkit.enable = true;

	services.pipewire = {
		enable = true;
		alsa.enable = true;
		alsa.support32Bit = true;
		pulse.enable = true;
	};

	services.openssh = {
		enable = true;
		settings = {
			PermitRootLogin = "no";
			PasswordAuthentication = true;
			AllowUsers = [ "lukas" ];
		};
	};

	hardware.bluetooth = {
		enable = true;
		powerOnBoot = true;
	};

	services.blueman.enable = true;

	# Define a user account. Don't forget to set a password with ‘passwd’.
	users.users."lukas" = {
  		isNormalUser = true;
    		description = "Im the owner btw";
		extraGroups = [ "networkmanager" "wheel" "input"];
		packages = with pkgs; [];
		openssh.authorizedKeys.keys = [
			# SSH public key removed from this backup, add it back before using this file
		];
	};


	programs.hyprland = {
		enable = true;
		withUWSM = true;
		xwayland.enable = true;
	};

	programs.hyprlock.enable = true;
	



	programs.steam = {
		enable = true;
		remotePlay.openFirewall = true;
		dedicatedServer.openFirewall = true;
	};

	programs.openlogi = {
		enable = true;
		#launchAtLogin = true;
	};

	programs.ironbar.enable = true;
	services.upower.enable = true;

	
	# For closesourced stuff
	nixpkgs.config.allowUnfree = true;

	# CAUSION skippes seafty vaurnability check!!!
	nixpkgs.config.permittedInsecurePackages = [
		"clion-2026.2.4.1"
		"pycharm-2026.2.4.1"
		"rider-2026.2.4"
	];

	# List of packages
	# Package list? https://search.nixos.org/
	environment.systemPackages = with pkgs; [
		## term apps
		btop
		neovim

		## sysapps
		pavucontrol

		## tools
		clang	
		git
		gnumake
		llvmPackages.clang
		#llvmPackages.clang.dev
		llvmPackages.llvm	
		llvmPackages.llvm.dev
		llvmPackages.lld
		ninja
	
		## larp (ricing bullshit to flex my skill)
		adwaita-icon-theme
		fetch
		nerd-fonts.jetbrains-mono

		## hyprland
		elephant #for walker
		#fuzzel #app launcher backup
		hyprpaper
		hyprlock
		ironbar #top bar
		swaynotificationcenter #notifications
		tuigreet #greeter
		walker #app launcher
		wl-clipboard
	
	
		## gui apps
		chromium
		nautilus
		kitty
		#jetbrains.clion
		#jetbrains.pycharm
		#jetbrains.rider
		jetbrains-toolbox
		openlogi
	];

	#fonts.fontconfig.enable = true;
	fonts.enableDefaultPackages = true;

	fonts.packages = with pkgs; [
		nerd-fonts.jetbrains-mono
	];
	
	fonts.fontconfig = {
		enable = true;
		defaultFonts = {
			monospace = [ "JetBrainsMono Nerd Font" ];
		};
	};

 	# List services that you want to enable:

  	# Enable the OpenSSH daemon.
  	# services.openssh.enable = true;
	
  	# Open ports in the firewall.
  	# networking.firewall.allowedTCPPorts = [ ... ];
  	# networking.firewall.allowedUDPPorts = [ ... ];
  	# Or disable the firewall altogether.
  	# networking.firewall.enable = false;

  	# Copy the NixOS configuration file and link it from the resulting system
  	# (/run/current-system/configuration.nix). This is useful in case you
  	# accidentally delete configuration.nix.
  	# system.copySystemConfiguration = true;

  	# This option defines the first version of NixOS you have installed on this particular machine,
  	# and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  	#
  	# Most users should NEVER change this value after the initial install, for any reason,
  	# even if you've upgraded your system to a new NixOS release.
  	#
  	# This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  	# so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  	# to actually do that.
  	#
  	# This value being lower than the current NixOS release does NOT mean your system is
  	# out of date, out of support, or vulnerable.
  	#
  	# Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  	# and migrated your data accordingly.
  	#
  	# For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
	system.stateVersion = "26.11"; # Did you read the comment?
}
