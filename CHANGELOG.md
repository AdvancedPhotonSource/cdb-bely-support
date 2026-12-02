# Changelog

## v2026.12.1
* **Breaking:** `install_glassfish.sh` reads the admin password file from
  `CDB_BELY_SUPPORT_GLASSFISH_ADMIN_PASSWORD_FILE` (was `CDB_GLASSFISH_ADMIN_PASSWORD_FILE`, no fallback).
  Applications must export the new name before running `make support`.
* App-neutral names: internal `CDB_HOST_ARCH`/`CDB_HOSTNAME` renamed to `CDB_BELY_SUPPORT_HOST_ARCH`/`CDB_BELY_SUPPORT_HOSTNAME`.
* shellcheck fixes in the current installers (quoting, `cd ... || exit`, unused variables, JDK glob test);
  `install_netbeans.sh` no longer fails when `currentNetbeans` doesn't exist yet.
* CI: shellcheck and a Linux install smoke test (`.github/workflows/shellcheck.yml`).
* README: environment variables and shared CDB/BELY support directory.

## v2026.12.0
* Initial release, extracted with full history from ComponentDB `support/`.
  * Scripts are unchanged from ComponentDB; `bin/` matches its `support/bin/` byte for byte.
  * Added `LICENSE` (copied from ComponentDB), `README.md`, `.gitignore` and this changelog.
