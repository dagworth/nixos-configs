{ config, pkgs, ... }:

{
	services.xserver.videoDrivers = [ "amdgpu" "nvidia" ];

	hardware.graphics = {
		enable = true;
		enable32Bit = true;
	};

	hardware.nvidia = {
		modesetting.enable = true;
		open = true;
		nvidiaSettings = true;
		package = config.boot.kernelPackages.nvidiaPackages.stable;

		powerManagement.enable = true;
		powerManagement.finegrained = true;

		prime = {
			offload = {
				enable = true;
				enableOffloadCmd = true;
			};
			amdgpuBusId = "PCI:101:0:0";
			nvidiaBusId = "PCI:1:0:0";
		};
	};
}
