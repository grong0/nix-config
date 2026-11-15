# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{
	lib,
	inputs,
	outputs,
	pkgs,
	...
}: {
	# You can import other home-manager modules here
	imports = [
		# If you want to use modules your own flake exports (from modules/home-manager):

		# Or modules exported from other flakes (such as nix-colors):
		# inputs.nix-colors.homeManagerModules.default

		# You can also split up your configuration and import pieces of it here:
		# ./nvim.nix

		inputs.zen-browser.homeModules.beta
	] ++ (with outputs.homeManagerModules.apps; [
		alacritty
		hyprland
		hyprpaper
		waybar
		vesktop
		webcord
		mako
		zed-editor
		eww
		btop
		neovim
		webcord
		rofi
		vscode
		obsidian
		zsh
		sway
		mangohud
	]);

	nixpkgs = {
		# You can add overlays here
		overlays = [
			# Add overlays your own flake exports (from overlays and pkgs dir):
			# outputs.overlays.additions
			# outputs.overlays.modifications
			outputs.overlays.unstable-packages
			# outputs.overlays.nix-ros-overlay
			# outputs.overlays.firefox-overlay
			outputs.overlays.openblas

			# You can also add overlays exported from other flakes:
			# neovim-nightly-overlay.overlays.default

			# Or define it inline, for example:
			# (final: prev: {
			#   hi = final.hello.overrideAttrs (oldAttrs: {
			#     patches = [ ./change-hello-to-hi.patch ];
			#   });
			# })
			# (final: prev: {
			# 	postman = prev.postman.overrideAttrs(old: rec {
			# 		version = "20230716100528";
			# 		src = final.fetchurl {
			# 			url = "https://web.archive.org/web/${version}/https://dl.pstmn.io/download/latest/linux_64";
			# 			sha256 = "sha256-svk60K4pZh0qRdx9+5OUTu0xgGXMhqvQTGTcmqBOMq8=";
			# 			name = "${old.pname}-${version}.tar.gz";
			# 		};
			# 	});
			# })
			# (
			# 	let
			# 		moz-rev = "master";
			# 		moz-url = builtins.fetchTarball { url = "https://github.com/mozilla/nixpkgs-mozilla/archive/${moz-rev}.tar.gz";};
			# 		nightlyOverlay = (import "${moz-url}/firefox-overlay.nix");
			# 	in
			# 		nightlyOverlay
			# )
		];
		# Configure your nixpkgs instance
		config = {
			# Disable if you don't want unfree packages
			allowUnfree = true;
			# Workaround for https://github.com/nix-community/home-manager/issues/2942
			allowUnfreePredicate = _: true;
		};
	};

	home = {
		username = "garrett";
		homeDirectory = "/home/garrett";

		# The home.packages option allows you to install Nix packages into your
		# environment.
		packages = with pkgs; [
			# # Adds the 'hello' command to your environment. It prints a friendly
			# # "Hello, world!" when run.
			# pkgs.hello

			# # It is sometimes useful to fine-tune packages, for example, by applying
			# # overrides. You can do that directly here, just don't forget the
			# # parentheses. Maybe you want to install Nerd Fonts with a limited number of
			# # fonts?
			# (pkgs.nerdfonts.override { fonts = [ "FantasqueSansMono" ]; })

			# # You can also create simple shell scripts directly inside your
			# # configuration. For example, this adds a command 'my-hello' to your
			# # environment:
			# (pkgs.writeShellScriptBin "my-hello" ''
			#   echo "Hello, ${config.home.username}!"
			# '')
			zsh
			oh-my-zsh
			nanorc
			firefox
			# latest.firefox-nightly-bin
			thunar
			nautilus
			(python3.withPackages (ps: with ps; [
				python-lsp-server
				python-lsp-jsonrpc
				python-lsp-black
				python-lsp-ruff
				pyls-isort
				pyls-flake8
				flake8
				isort
				black
				tkinter
			]))
			mypy
			syncthing
			# (discord.override {
			# 	# withOpenASAR = true;
			# 	withVencord = true;
			# })
			mattermost-desktop
			keepassxc
			fastfetch
			nitch
			git
			slack
			nodejs_26
			eslint
			openssl
			go
			gopls
			gnumake
			jdk21
			maven
			zip
			unzip
			rustup
			# rustc
			eza
			monitor
			upower
			fd
			zoxide
			calc
			grim
			swappy
			slurp
			ripgrep
			fzf
			gitui
			gdb
			usbutils
			udiskie
			udisks
			unstable.arduino-ide
			arduino-cli
			# appimagekit
			brightnessctl
			pamixer
			jq
			unstable.postman
			# obsidian
			valgrind
			sonar-scanner-cli
			imv
			gimp
			poetry
			libreoffice
			powertop
			dnsmasq
			wine
			teensy-loader-cli
			# libsForQt5.bismuth
			cargo-tauri
			waydroid
			tailwindcss
			gparted
			pgadmin4
			screen
			# unstable.multipass
			p7zip
			# notepadqq # ! WARN: uses electron? and qtwebengine that takes literal years to build (both insecure)
			distrobox
			google-fonts
			godot_4
			inkscape
			pavucontrol
			alejandra
			# nixd
			nil
			wine
			ocaml
			dune_3
			yt-dlp
			libgccjit
			gcc
			stlink
			stlink-tool
			dotnet-sdk
			stm32cubemx
			stm32loader
			stm32flash
			# openocd
			platformio-core
			smlnj
			vlc
			obs-studio
			wtfutil
			openscad
			freecad-wayland
			kicad
			parsec-bin
			bitwarden-desktop
			# teamviewer
			chromium
			# quartus-prime-lite
			blender
			# mangohud
			mangojuice
			openfpgaloader
			prismlauncher
			etterna
			qdirstat
			osu-lazer-bin
			# steamtinkerlaunch
			# nexusmods-app
			picotool
			openocd-rp2040
			libusb1
			kdePackages.kdenlive
			xenia-canary
			itch
			goverlay
			proton-vpn
			musescore
			muse-sounds-manager
			reaper
			alsa-scarlett-gui
			asio
		] ++ [
			# inputs.firefox-nightly.packages.${pkgs.stdenv.hostPlatform.system}.firefox-nightly-bin
		];

		# Home Manager is pretty good at managing dotfiles. The primary way to manage
		# plain files is through 'home.file'.
		file = {
			# # Building this configuration will create a copy of 'dotfiles/screenrc' in
			# # the Nix store. Activating the configuration will then make '~/.screenrc' a
			# # symlink to the Nix store copy.
			# ".screenrc".source = dotfiles/screenrc;

			# # You can also set the file content immediately.
			# ".gradle/gradle.properties".text = ''
			#   org.gradle.console=verbose
			#   org.gradle.daemon.idletimeout=3600000
			# '';
		};

		# Home Manager can also manage your environment variables through
		# 'home.sessionVariables'. If you don't want to manage your shell through Home
		# Manager then you have to manually source 'hm-session-vars.sh' located at
		# either
		#
		#  ~/.nix-profile/etc/profile.d/hm-session-vars.sh
		#
		# or
		#
		#  ~/.local/state/nix/profiles/profile/etc/profile.d/hm-session-vars.sh
		#
		# or
		#
		#  /etc/profiles/per-user/garrett/etc/profile.d/hm-session-vars.sh
		#
		sessionVariables = {
			# NODE_HOME = "${pkgs.nodejs_21}";
			DEFAULT_BROWSER = "${inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/zen";
		};

		# https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
		stateVersion = "26.05";
	};

	# Let Home Manager install and manage itself.
	programs.home-manager = {
		enable = true;
	};

	# Currently Doesn't do Anything
	programs.autorandr = {
		enable = true;
		profiles = {
			"desktop" = {
				fingerprint = {
					"AOPEN" = "DP-0";
					"Samsung" = "DP-1";
					"HP" = "HDMI-0";
				};
				config = {
					Samsung = {
						enable = true;
						primary = false;
						position = "-1920x0";
						mode = "1920x1080";
						rate = "60.00";
						rotate = "normal";
					};
					AOPEN= {
						enable = true;
						primary = true;
						position = "0x0";
						mode = "1920x1080";
						rate = "164.92";
						rotate = "normal";
					};
					HP = {
						enable = true;
						primary = false;
						position = "1920x0";
						mode = "1920x1080";
						rate = "60.00";
						rotate = "normal";
					};
				};
			};
		};
	};

	programs.git = {
		enable = true;
		settings = {
			user = {
				name = "grong0";
				email = "garrett59100@gmail.com";
			};
			init.defaultBranch = "main";
		};
	};
	
	programs.zen-browser = {
		enable = true;
		setAsDefaultBrowser = true;
	};
	
	xdg.mimeApps = {
		enable = true;
		
		defaultApplications = {
			"text/html" = "zen.desktop";
			"x-scheme-handler/http" = "zen.desktop";
			"x-scheme-handler/https" = "zen.desktop";
			"x-scheme-handler/about" = "zen.desktop";
			"x-scheme-handler/unknown" = "zen.desktop";
		};
	};

	# for bitwarden-desktop
	nixpkgs.config.permittedInsecurePackages = [
		"electron-39.8.10"
	];

	# Nicely reload system units when changing configs
	systemd.user.startServices = "sd-switch";
}
