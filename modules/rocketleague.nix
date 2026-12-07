{
  config,
  pkgs,
  inputs,
  ...
}:
{

  environment.systemPackages = with pkgs; [
    inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.rocket-league
  ];
}
