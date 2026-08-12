{ pkgs ? import <nixpkgs> }:

pkgs.mkShell {
  packages = with pkgs; [
    nixd
    nixfmt

    nodejs_24

    typescript
    typescript-language-server
  ];

  shellHook = ''
    export COREPACK_HOME=$PWD/.corepack
    mkdir -p  "$COREPACK_HOME"
    corepack enable --install-directory "$COREPACK_HOME"
    export PATH="$COREPACK_HOME:$PATH"

    echo "Entered Medusa PayMongo Plugin Shell"
    node --version
    tsc --version
    corepack --version
    yarn --version
  '';
}
