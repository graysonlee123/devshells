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
