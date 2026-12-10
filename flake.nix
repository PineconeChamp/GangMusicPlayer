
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

      qt = pkgs.qt6.env "qt6" [
        pkgs.qt6.qtbase
        pkgs.qt6.qtdeclarative
        pkgs.qt6.qttools
        pkgs.qt6.qtsvg
        pkgs.qt6.qtwayland
      ];
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          # C/C++ Toolchain
          gcc
          clang
          clang-tools
          cmake
          ninja
          gnumake
          gdb
          pkg-config

          # Qt
          qt

          # OpenGL
          libGL
          libglvnd
        ];

        CC = "clang";
        CXX = "clang++";

        shellHook = ''
          echo "C++ development environment loaded."
          
          mkdir -p .vscode
          ln -sfn "$(which qtpaths)" .vscode/qtpaths

          pkg-config --cflags Qt6Widgets \
            | xargs -n1 > compile_flags.txt
        '';
      };
    };
}
