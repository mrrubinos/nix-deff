{
  description = "deff - Interactive side-by-side git diff viewer for PR review";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    supportedSystems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
  in {
    packages = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      deff = pkgs.rustPlatform.buildRustPackage {
        pname = "deff";
        version = "0.1.0-unstable-2026-02-26";

        src = pkgs.fetchFromGitHub {
          owner = "flamestro";
          repo = "deff";
          rev = "83e787b3c49cfd633d8a86753eb8b485a761c58c";
          hash = "sha256-O8h+SinSH2r9qOr0NPOYo0VnYIuUIDnq98NRbgVQJdU=";
        };

        cargoHash = "sha256-1nLvRNKBXm3d/PNx3JgfpZkpTFrh46eZo1XJb7qoS/g=";

        meta = with pkgs.lib; {
          description = "Interactive side-by-side git diff viewer for PR review";
          homepage = "https://github.com/flamestro/deff";
          license = licenses.mit;
          mainProgram = "deff";
        };
      };

      default = self.packages.${system}.deff;
    });
  };
}
