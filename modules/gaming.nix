{ config, pkgs, inputs, ... }:

{

  imports =
    [ # Include the results of the hardware scan.
      ./rocketleague.nix
      ./steam.nix
    ];



  programs.gamescope = {
    enable = true;
    capSysNice = false;
  };

    programs.gamemode = {
      enable = true;
    };

   environment.systemPackages = with pkgs; [
      inputs.scopebuddy.packages.${pkgs.stdenv.hostPlatform.system}.default
      jq
   ];

   hardware.uinput.enable = true;
   hardware.steam-hardware.enable = true;
}








