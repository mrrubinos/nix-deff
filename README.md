# nix-deff

Nix flake for [deff](https://github.com/flamestro/deff), an interactive side-by-side git diff viewer for PR review.

## Usage

### Run directly

```sh
nix run github:mrrubinos/nix-deff
```

### Add to a flake

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-deff.url = "github:mrrubinos/nix-deff";
  };

  outputs = { nixpkgs, nix-deff, ... }: {
    # Use the package
    # nix-deff.packages.${system}.deff
  };
}
```

### Install in a devShell

```nix
devShells.default = pkgs.mkShell {
  packages = [ nix-deff.packages.${system}.deff ];
};
```

## Supported systems

- `x86_64-linux`
- `aarch64-linux`
- `x86_64-darwin`
- `aarch64-darwin`

## License

This flake packaging is MIT. deff itself is [MIT licensed](https://github.com/flamestro/deff/blob/main/LICENSE).
