# Liquibase Community Image Builds

Custom [Liquibase](https://www.liquibase.com/) community edition Docker images with
popular database drivers pre-installed. Published privately to the GitHub Container
Registry (GHCR) for the `easydynamics-edgelabs` organization.

## Why This Exists

Starting with Liquibase 5.0, the community edition Docker image
(`liquibase/liquibase`) no longer includes database drivers. This repository
builds images with drivers pre-installed so teams can use Liquibase without
manual driver setup.

## Included Drivers

| Driver | JDBC URL Prefix | Use Case |
|--------|----------------|----------|
| **mssql** | `jdbc:sqlserver://` | Azure SQL Database, SQL Server |
| **postgresql** | `jdbc:postgresql://` | PostgreSQL |
| **mysql** | `jdbc:mysql://` | MySQL |

Driver selection is automatic based on the JDBC connection URL — no additional
configuration is needed.

## Base Image

`liquibase/liquibase:5.0.2` (pinned). See [Upgrading](#upgrading-the-base-image)
to update.

## Usage

### Authentication

Authenticate to GHCR with a GitHub personal access token that has `read:packages`
scope:

```bash
echo $GITHUB_TOKEN | docker login ghcr.io -u USERNAME --password-stdin
```

### Pulling the Image

```bash
# Latest
docker pull ghcr.io/easydynamics-edgelabs/liquibase-community-image-builds:latest

# Specific version
docker pull ghcr.io/easydynamics-edgelabs/liquibase-community-image-builds:v1.0.0
```

### Running Liquibase

#### Azure SQL / MSSQL

```bash
docker run --rm \
  -v /path/to/changelog:/liquibase/changelog \
  -e LIQUIBASE_COMMAND_URL="jdbc:sqlserver://myserver.database.windows.net:1433;databaseName=mydb;encrypt=true;trustServerCertificate=false" \
  -e LIQUIBASE_COMMAND_USERNAME="myuser" \
  -e LIQUIBASE_COMMAND_PASSWORD="mypassword" \
  ghcr.io/easydynamics-edgelabs/liquibase-community-image-builds:latest \
  update
```

#### PostgreSQL

```bash
docker run --rm \
  -v /path/to/changelog:/liquibase/changelog \
  -e LIQUIBASE_COMMAND_URL="jdbc:postgresql://localhost:5432/mydb" \
  -e LIQUIBASE_COMMAND_USERNAME="myuser" \
  -e LIQUIBASE_COMMAND_PASSWORD="mypassword" \
  ghcr.io/easydynamics-edgelabs/liquibase-community-image-builds:latest \
  update
```

#### MySQL

```bash
docker run --rm \
  -v /path/to/changelog:/liquibase/changelog \
  -e LIQUIBASE_COMMAND_URL="jdbc:mysql://localhost:3306/mydb" \
  -e LIQUIBASE_COMMAND_USERNAME="myuser" \
  -e LIQUIBASE_COMMAND_PASSWORD="mypassword" \
  ghcr.io/easydynamics-edgelabs/liquibase-community-image-builds:latest \
  update
```

## Image Tags

| Trigger | Tags Created |
|---------|-------------|
| Push to `main` | `latest` |
| Git tag `v1.2.3` | `v1.2.3`, `1.2.3`, `1.2`, `1` |

## Upgrading the Base Image

1. Update the `FROM` line in `Dockerfile` to the new Liquibase version.
2. Test locally: `docker build -t liquibase-test .`
3. Open a PR, get it reviewed and merged.
4. Tag a new release: `git tag v<version> && git push --tags`

## Adding a Driver

1. Add `RUN lpm add <driver> --global` to the `Dockerfile`.
2. Update the driver table in this README.
3. Test locally, open a PR, tag a release.

## Post-Setup: Package Visibility

After the first successful workflow run, an org admin must set the GHCR package
visibility to **Private** in the GitHub organization's Packages settings.
