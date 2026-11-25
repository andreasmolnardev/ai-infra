---
name: docker
description: Docker conventions for multi-stage builds, layer caching, image tagging, security, and Compose workflows.
---

# Docker

Load alongside `skills/deployment-verification` when building or deploying containers.

## Conventions

- **Multi-stage builds**: Separate build toolchains from minimal runtime images to keep images small and secure.
- **Deterministic builds & caching**: Pin base image versions, copy lockfiles/manifests before source code for layer caching, and keep `.dockerignore` clean.
- **Non-root runtime**: Run application processes as a non-root user where practical.
- **Explicit tagging**: Tag images with Git SHA or semantic version in addition to any moving tag; verify digests during deployment.
- **Healthchecks**: Expose a clear healthcheck or readiness endpoint for orchestrators.
