{ config, pkgs, ... }:

{
	home.username = "larry";
	home.homeDirectory = "/home/larry";
	home.stateVersion = "26.05";

	programs.firefox = {
		enable = true;

		profiles.default = {
			isDefault = true;
			userChrome = ./dotfiles/firefox/chrome/userChrome.css;
			settings = {
				"toolkit.legacyUserProfileCustomizations.stylesheets" = true;
				"font.default.x-western" = "sans-serif";
				"font.name.sans-serif.x-western" = "Atkinson Hyperlegible";
				"font.size.variable.x-western" = 15;
				"xpinstall.signatures.required" = false;
			};
		};
	};

	programs.vscode = {
		enable = true;
		package = pkgs.vscode;

		profiles.default.extensions = with pkgs.vscode-extensions; [
			bbenoist.nix
			dracula-theme.theme-dracula
			vscode-icons-team.vscode-icons
		];
	};

	programs.git = {
		enable = true;
		settings.user = {
			name = "larry";
			email = "larryhe360@gmail.com";
		};
	};

	home.pointerCursor = {
		name = "Bibata-Modern-Classic";
		package = pkgs.bibata-cursors;
		size = 24;
		gtk.enable = true;
	};

	xdg.configFile = {
		"hypr".source = ./dotfiles/hypr;
		"quickshell".source = ./dotfiles/quickshell;
		"kitty".source = ./dotfiles/kitty;
		"rofi".source = ./dotfiles/rofi;
		"Code/User/settings.json".source = ./dotfiles/vscode/settings.json;
	};

	home.file = {
		".bashrc".source = ./dotfiles/.bashrc;
	};

	home.packages = with pkgs; [
		btop
		htop
		kitty
		brightnessctl
		rofi
		hyprpaper
		burpsuite
		qbittorrent
		yazi
		pkgs.spotify-spotx
		fastfetch
		vlc
		mpv
		micro
		pokeget-rs
		pulseaudio
		inkscape
		unzip
		godot_4-mono
		qtcreator
		grim
		slurp
		wl-clipboard
		vinegar
		wireshark
		zed-editor
		anki
		quickshell
		discord
	];
}
