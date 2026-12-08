{ config, pkgs, inputs, ... }:

{
  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [ 
      proton-cachyos-bin_edge
    ];
    extraPackages = with pkgs; [
      gamescope
      inputs.scopebuddy.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };

  # Ensures DualSense hidraw/uinput rules work cleanly inside Steam & gamescope
  hardware.steam-hardware.enable = true;
  hardware.uinput.enable = true;
}
