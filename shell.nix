{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  packages = with pkgs; [
    clang
    cmake
  ];
  shellHook = ''
    echo "Welcome to C dev shell"
    clang -v
    cmake --version
  '';
}
