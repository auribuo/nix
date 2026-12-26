{ pkgs, ... }: {
  home.packages = with pkgs; [
    zoxide
    eza
  ];

  imports = [
    ./fish.nix
    ./omp.nix
  ];
}
