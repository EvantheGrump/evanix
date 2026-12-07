{ config, pkgs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./rocketleague.nix
      ./steam.nix
    ];



    programs.gamescope = {
      enable = true;
    };

    programs.gamemode = {
      enable = true;
    };


   environment.systemPackages = with pkgs; [
     gamescope
   ];


}








