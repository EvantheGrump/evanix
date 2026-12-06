{ config, pkgs, ... }:

{

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/evan/.config/nix/evanix"; # sets NH_OS_FLAKE variable for you
  };


  environment.systemPackages = with pkgs; [
    wget
    nixfmt
    git
    gh
  ];


}
