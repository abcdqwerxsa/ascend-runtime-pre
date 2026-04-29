# Ascend Docker Runtime Override for NPU Container Toolkit

Update the Ascend Docker Runtime bundled in `cr.openfuyao.cn/openfuyao/npu-container-toolkit` to align with driver version **25.5.2**.

## Why

The NPU driver has been upgraded to 25.5.2, but the OCI runtime shipped in the openfuyao image is outdated. This project rebuilds the image with the matching runtime version.

## Runtime Version

- **Version:** v7.1.RC1
- **Arch:** aarch64
- **Source path:** `usr/local/Ascend/Ascend-Docker-Runtime/`

## Build

```bash
docker build -t npu-container-toolkit:25.5.2 .
```

The Dockerfile:

1. Uses `cr.openfuyao.cn/openfuyao/npu-container-toolkit:latest` as base
2. Removes the bundled `/var/lib/ascend-docker-runtime`
3. Copies the updated runtime into the same path

## Update Runtime

When a newer runtime is needed:

```bash
# Extract new runtime package here, replacing usr/local/Ascend/Ascend-Docker-Runtime/
tar -xzf ascend-docker-runtime.tar.gz
# Rebuild
docker build -t npu-container-toolkit:25.5.2 .
```
