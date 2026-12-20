{ ... }:
{
  imports = [
    ./noctalia.nix
    ./umbriel.nix
  ];
  programs.luciole.enable = true;
}
