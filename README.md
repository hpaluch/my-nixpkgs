# Henryk's packages for Nix(OS)

Here are my packages for Nix(OS).

> Note: this repository aims to complement my existing Guix repository
> from https://github.com/hpaluch/guix-packages
> It is my research to compare Nix(OS) and Guix (System/SD) and find out
> what is better for my use.

# Using locally

Example to build and run locally for "clockres" utility - from [pkgs/clockres/README.md](pkgs/clockres/README.md)

```shell
cd pkgs/clockres
nix-build
# now test compiled binary:
./result/bin/clockres
```

# Using as channel

Based on excellent guide from https://gist.github.com/nat-418/ce9b5e9f49c969538947d66924345bbe
do this:

```shell
nix-channel --add https://github.com/hpaluch/my-nixpkgs/archive/master.tar.gz hpaluch
nix-channel --update --tarball-ttl 0 hpaluch
nix-channel --list

  # output:
  # hpaluch https://github.com/hpaluch/my-nixpkgs/archive/master.tar.gz

nix-env -qa --file '<hpaluch>' # list packages in channel "hpaluch"

  # output:
  # clockres-0.2.0
  # pil-git-scripts-0.99.2

nix-env --install --file '<hpaluch>' clockres
nix-env -q --description clockres

  # output:
  # clockres-0.2.0  Tool to print OS clock resolution for clock_gettime(2) call

# run installed program:
clockres
```

Same for other packages (`pil-git-scripts`, etc...):
```shell
# setup channel as shown above... and then:
nix-env --install --file '<hpaluch>' pil-git-scripts
```

# Resources
- intro to building Go package: https://nixos.org/manual/nixpkgs/stable/
- nat-418's guides (very good!):
  - https://gist.github.com/nat-418/a0297d5b966f8412a154352bef839101
  - https://gist.github.com/nat-418/ce9b5e9f49c969538947d66924345bbe
