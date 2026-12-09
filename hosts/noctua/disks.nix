
{ config, pkgs, pkgs-custom, ... }:

{
	boot.supportedFilesystems = ["ntfs"];
	fileSystems."/mnt/storage" = {
		device = "/dev/disk/by-uuid/75da3c77-71c1-4168-bf94-cc9070f362c3";
		fsType = "ext4";
		options = ["defaults" "noatime" "nofail"];
	};

	fileSystems."/srv/media" = {
		device = "/mnt/storage/media";
		fsType = "none";
		options = ["bind" "nofail"];
		depends = ["/mnt/storage"];
	};

	systemd.tmpfiles.rules = [
		"d /mnt/storage/games 0755 gaming users -"
		"d /mnt/storage/games/SteamLibrary 0755 gaming users -"
		"d /var/cache/jellyfin/transcodes-ram 0750 jellyfin jellyfin -"
		"d /srv/media/tdarr-cache 2770 tdarr media -"
	];

	fileSystems."/var/cache/jellyfin/transcodes-ram" = {
		device = "tmpfs";
		fsType = "tmpfs";

		options = [
			"size=16G"
			"mode=0750"
			"uid=989"
			"gid=985"
			"nosuid"
			"nodev"
			"noexec"
		];
	};

	systemd.services.jellyfin.unitConfig.RequiresMountsFor = 
		"/var/cache/jellyfin/transcodes-ram";
}

