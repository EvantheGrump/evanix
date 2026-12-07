{ config, pkgs, ... }:

{

   programs.steam = {
     enable = true;
     extraCompatPackages = with pkgs; [ 
       proton-cachyos-bin_edge
     ];
   };

   environment.systemPackages = with pkgs; [
   ];


}








