{ pkgs, system }:
{
  packages = {
    python-bcb = import ./python-bcb.nix { inherit pkgs; };
  };
}
