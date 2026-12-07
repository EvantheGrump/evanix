{ config, pkgs, ... }:

{
  fonts.packages = with pkgs; [
    ibm-plex
    nerd-fonts.blex-mono
  ];
}








