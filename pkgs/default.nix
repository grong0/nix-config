# Custom packages, that can be defined similarly to ones from nixpkgs
# You can build them using 'nix build .#example'
# example = pkgs.callPackage ./example { };
{ pkgs, ... }:
{
	winboat = pkgs.callPackage ./winboat {};
	fastx-client = pkgs.callPackage ./fastx-client {};
}
