# cdb-bely-support

Runtime installers shared by [ComponentDB](https://github.com/AdvancedPhotonSource/ComponentDB)
(CDB) and [BELY](https://github.com/AdvancedPhotonSource/BELY). They download and set up the
Eclipse Temurin JDK, Payara, Apache Ant and (for development) NetBeans in a per-host support
directory. Both applications include this repo as a git submodule at `support/`.

## Layout

```
bin/
  versions.sh                single source of runtime versions
  install_minimal.sh         JDK + Ant + Payara (what `make support` runs)
  install_java_packages.sh   install_java.sh, install_ant.sh, install_glassfish.sh
  install_java.sh            Temurin JDK      -> java/<host-arch>/
  install_ant.sh             Apache Ant       -> ant/
  install_glassfish.sh       Payara + domain  -> payara/<host-arch>/
  install_netbeans.sh        NetBeans IDE     -> netbeans/ (development hosts)
  clean_all.sh               removes install outputs
  build_*.sh, install_*.sh   legacy Python/MySQL builders, kept but unused by current releases
```

Downloads go to `src/` and are unpacked in `build/`. All paths are relative to the
directory that holds `bin/`.

## Versions

`bin/versions.sh` is the only place versions are set (JDK, Payara, Ant, NetBeans, plus
Payara heap and Hazelcast port). Every value can be overridden from the environment:

```sh
PAYARA_VERSION=7.2026.12 make support
JAVA_VERSION=25.0.5.1+2 JAVA_FEATURE_VERSION=25 make support
```

## Use as a submodule

```sh
# Add to an application repo
git submodule add https://github.com/AdvancedPhotonSource/cdb-bely-support.git support
git -C support checkout v2026.12.0

# Clone an application with the submodule
git clone --recurse-submodules <app-repo-url>

# Existing clone, or after pulling a new submodule pin
git submodule update --init
```

## How applications use it

The application doesn't run the scripts in place. Its install script (e.g. CDB's
`sbin/cdb_install_support.sh`) copies this tree into a per-host directory such as
`$CDB_INSTALL_DIR/support-<hostname>/` and runs `bin/clean_all.sh` and `bin/install_minimal.sh`
there. Copy without the submodule's `.git` file so the per-host directory isn't mistaken for a
git worktree:

```sh
tar -C support --exclude=.git -cf - . | tar -C "$SUPPORT_DIR" -xf -
```

`install_glassfish.sh` reads the admin password file path from
`CDB_GLASSFISH_ADMIN_PASSWORD_FILE`, which the application's setup script sets.

## License

See [LICENSE](LICENSE). Per-file copyright headers are unchanged.

## Provenance

Extracted from ComponentDB `support/` at `aac68b249a6165bca724a2e5a702c35e312e1188` (branch `v3.19.0`),
keeping full history.
