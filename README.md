# Package assembly line

## Requirements

Linux host: `docker` with `buildx` and `compose` (or a per-distro VMs)

Windows/Mac: rather per-distro VMs than `Windows Subsystem for Linux` or `Colima`

## Builder: docker images with bake

```sh
# bake all images
docker buildx bake -f build-env-bake-compose.yml
# or a selected one
docker buildx bake -f build-env-bake-compose.yml alma8
```

```sh
# clean up
docker builder prune -fa
```

## Build package

```sh
cd alma8/tint2
docker-compose up  --remove-orphans
```
