# gs-pypi Gentoo Overlay

A Gentoo overlay providing ebuilds for g-sorcery and gs-pypi, tools for automatically generating ebuilds from PyPI packages.

## Packages

| Package | Description |
|---------|-------------|
| `app-portage/g-sorcery` | Framework for automated ebuild generators |
| `app-portage/gs-pypi` | g-sorcery backend for PyPI packages |
| `dev-python/fusepy` | Simple ctypes bindings for FUSE (dependency for FUSE overlay feature) |

## Installation

### Add the overlay

Create `/etc/portage/repos.conf/gs-pypi.conf`:

```ini
[gs-pypi]
location = /var/db/repos/gs-pypi
auto-sync = no
```

### Install packages

```bash
emerge -av app-portage/gs-pypi
```

This will pull in g-sorcery and fusepy as dependencies.

## Usage

### Sync the PyPI database

```bash
gs-pypi -r pypi sync
```

The database is stored in `/var/lib/g-sorcery` by default.

### Mount as FUSE overlay

```bash
mkdir -p /mnt/pypi-fuse
gs-pypi -r pypi mount-overlay /mnt/pypi-fuse
```

Then add to `/etc/portage/repos.conf/pypi-fuse.conf`:

```ini
[pypi-fuse]
location = /mnt/pypi-fuse
masters = gentoo
auto-sync = no
```

### Generate static overlay

```bash
gs-pypi -o /var/db/repos/pypi-overlay -r pypi generate-tree
```

## Configuration

### Global config

`/etc/g-sorcery/g-sorcery.cfg`:

```ini
[main]
package_manager=portage
db_dir=/var/lib/g-sorcery    # optional, this is the default
```

### Backend config

`/etc/g-sorcery/gs-pypi.json` is installed by the gs-pypi package.

## Kernel Requirements

The FUSE functionality requires `CONFIG_FUSE_FS` enabled in your kernel (built-in or as module).

## Upstream

- g-sorcery: https://github.com/Miriup/g-sorcery
- gs-pypi: https://github.com/Miriup/gs-pypi

## License

GPL-2
