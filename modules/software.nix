{ config, pkgs, ... }:

{

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/evan/.config/nix"; # sets NH_OS_FLAKE variable for you
  };


  environment.systemPackages = with pkgs; [

    # Terminal
    wget
    nixfmt
    git
    gh


    # GUI
    pavucontrol
    tonearm
  ];


}
