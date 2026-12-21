# Each flake input that provides an overlay gets one line here.
# To add another: give it a `url` in flake.nix's inputs, then list its overlay below.
{ inputs, ... }:
{
	nixpkgs.overlays = [
		inputs.spotx.overlays.default
	];
}
