
{
  # This is the Dev Enviroment, run nix develop from the directory or enable devenv on your system, add a .envrc and allow the directory
  description = "C++ development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          gcc
          clang
          clang-tools
          cmake
          ninja
          gnumake
          gdb
          pkg-config
        ];

        shellHook = ''
          echo "C++ development environment loaded."
        '';
      };
    };
}
