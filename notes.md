
## Lab 2 (14 Dec)
- GPG-signed apt repo with aptly; client uses signed-by (apt-key is deprecated)
- Released 1.0.1, rolled back repo with 'aptly publish switch' to snapshot 1.0.0
- apt does NOT downgrade by itself: needed 'apt install --allow-downgrades robot-status=1.0.0'
- apt update failed 'Connection refused': repo server was not running
- Wrong signing key -> apt refuses the repo (signature check works)
