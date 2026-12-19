# NixOS configurations

Start in `modules/hosts/<host>/default.nix`. The `modules` list selects shared
profiles. The host's `imports` list adds hardware, storage and individual
features. Files prefixed with `_` are private to the host and imported directly.

| Host | Profiles and features |
| --- | --- |
| [duhaa](modules/hosts/duhaa/default.nix) | Desktop, NVIDIA, gaming, persistent storage and mail |
| [shafq](modules/hosts/shafq/default.nix) | Desktop with duhaa as a remote builder |
| [rais](modules/hosts/rais/default.nix) | Server with an explicit list of applications and services |

## Choosing modules

`import-tree` discovers the flake modules under `modules/`. Each file exports
a feature through `flake.nixosModules` or `flake.homeModules`. A host enables
it by importing it directly or through a profile.

- [NixOS base](modules/nixos/base/default.nix) sets up Nix, the `apkgs` overlay,
  networking, the console and shared tools.
- [Desktop](modules/nixos/desktop/default.nix) combines boot, networking,
  hardware, audio and the session with the [desktop home profile](modules/home/desktop/default.nix).
- [Server](modules/nixos/server/default.nix) provides SOPS, ACME, nginx and
  PostgreSQL. To run just one media service, import its module in the host
  instead of the entire [media profile](modules/nixos/server/media.nix).
- [Anas](modules/nixos/users/anas.nix) sets up the account and Home Manager.
  Extra home profiles such as [mail](modules/home/mail/default.nix) go in
  `home-manager.users.anas.imports`.

## Checking changes

Run `git add -N` on new files so the Git flake can see them. To compare the
system and Home Manager derivations for every host, run this before and after
a refactor with the same lock file.

```sh
nix eval --no-write-lock-file --json .#nixosConfigurations --apply '
  builtins.mapAttrs (_: host: {
    system = host.config.system.build.toplevel.drvPath;
    home = host.config.home-manager.users.anas.home.activationPackage.drvPath;
  })'
```
