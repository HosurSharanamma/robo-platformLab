# Robot platform lab

Small lab simulating a robot software platform: a Python status service packaged for Debian, delivered through a signed apt repo, containerised with hardening, and built and scanned in CI.

## What's inside
- `robot-status/` – service + `debian/` packaging (systemd unit, runs as non-root user `robot`)
- `Dockerfile` – slim image, non-root, security updates applied
- `.github/workflows/build.yml` – builds .deb (lintian), builds image, Trivy scan (fails on fixable HIGH/CRITICAL), CycloneDX SBOM
- `notes.md` – problems hit and how they were fixed

## Build the package
    cd robot-status && dpkg-buildpackage -us -uc -b

## Run the container hardened
    docker build -t robot-status .
    docker run -d -p 8082:8080 --read-only --cap-drop ALL \
      --security-opt no-new-privileges --pids-limit 100 --memory 128m robot-status

## Release and rollback (aptly)
    aptly snapshot create robot-<ver> from repo robot
    aptly publish switch -gpg-key=<key> lab robot-<ver>     # release
    aptly publish switch -gpg-key=<key> lab robot-<old>     # roll back repo
    apt install --allow-downgrades robot-status=<old>       # roll back a device
