{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    python312
    uv
    ruff
    gnumake
    nodejs_22
  ];

  shellHook = ''
    export PATH="$PWD/tools/bin:$PATH"
  '';
}
