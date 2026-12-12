# devshells

Reproducible development shell environments.

## Usage

Make sure Flakes are enabled on your system, then:

```shell
nix develop github:graysonlee123/devshells#<shell>
```

Or your own project's flake can pull it in.

## direnv

Create a `.envrc` file pointing to the flake:

```
use flake
```

To specify a named shell:

```
use flake .#<output>
```

## Troubleshooting

**Cannot pull a recent update**: Refresh the Flake's metadata:

```shell
nix flake metadata --refresh github:graysonlee123/devshells
```

Then eithe re-enter the directory, or run `nix-direnv-reload` while in the shell.
