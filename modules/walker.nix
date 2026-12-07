{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    walker
    elephant
    adwaita-icon-theme
    hicolor-icon-theme
  ];


}








