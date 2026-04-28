# Contributing

Thank you for your interest in contributing to this project.

## Making Changes

1. Create a feature branch from `main` using the naming convention:
   `{type}/{scope}-{description}` (e.g., `feat/drivers-add-oracle-driver`).
2. Make your changes and test locally by building the Docker image:

   ```bash
   docker build -t liquibase-test .
   docker run --rm liquibase-test --version
   ```

3. Update `CHANGELOG.md` with your changes under the `[Unreleased]` section.
4. Open a pull request against `main`.

## Adding a New Database Driver

1. Add a `RUN lpm add <driver-name> --global` line to the `Dockerfile`.
2. Test the build locally (see above).
3. Update the driver list in `README.md`.
4. Add an entry to `CHANGELOG.md`.

## Upgrading the Base Liquibase Version

1. Update the `FROM` line in `Dockerfile` to the new version.
2. Build and test locally to confirm drivers install correctly on the new version.
3. Update `README.md` if the version is referenced there.
4. Add an entry to `CHANGELOG.md`.
