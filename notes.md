
## Lab 2 (14 Dec)
- GPG-signed apt repo with aptly; client uses signed-by (apt-key is deprecated)
- Released 1.0.1, rolled back repo with 'aptly publish switch' to snapshot 1.0.0
- apt does NOT downgrade by itself: needed 'apt install --allow-downgrades robot-status=1.0.0'
- apt update failed 'Connection refused': repo server was not running
- Wrong signing key -> apt refuses the repo (signature check works)

## Lab 3 (14 Dec)
- Dockerfile on python:3.12-slim, runs as uid 10001 (non-root)
- Non-root alone blocked writes to /app; --read-only also blocked /tmp
- Hardened run: --read-only --cap-drop ALL --no-new-privileges --pids-limit 100 --memory 128m; app still works
- Size: slim 119 MB vs full 1.12 GB (~10x)
- Trivy slim: 56 HIGH, only 9 fixable (rest: no Debian fix yet) -> fail CI only on fixable (--ignore-unfixed)
- apt-get upgrade in Dockerfile: 9 -> 0 fixable, but image 119 -> 149 MB (extra layer)
  Better: rebuild regularly on updated base image (docker build --pull)
- SBOM with Syft (CycloneDX): counts files too; packages listed separately
- Trivy on 1.1 GB image very slow -> --scanners vuln; big images slow every pipeline
