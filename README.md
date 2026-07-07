# Headless Chromium in RedHat 10

Test harness for running puppeteer with an increasing set of OS dependencies until Chrome stops crashing. RedHat 10 removed X.Org related dependencies so we need to figure out the new dependencies.

```bash
buildah build -t test-headless-chromium . && \
  podman run -w=/src \
  -v test-headless-chromium-cache:/opt/app-root/src/.cache \
  -v .:/src \
  test-headless-chromium:latest 
```

The idea here is that you can iteratively update `Containerfile` with more OS packages until it passes.

A possibly more methodical approach to get a list of packages is to run `ldd` on the binary and then ask `dnf provides` what package might provide each shared lib.

Currently this passes but may not work for all frameworks such as Cypress.