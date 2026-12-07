{ config, pkgs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./rocketleague.nix
    ];



    programs.gamescope = {
      enable = true;
    };


   environment.systemPackages = with pkgs; [
     gamescope
   ];


}








