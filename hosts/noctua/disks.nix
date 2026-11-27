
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
	];
}

