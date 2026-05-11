# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Pin reusable workflow references to immutable commit SHAs and add Dependabot
  for automated version tracking

### Added

- Dockerfile extending `liquibase/liquibase:5.0.2` with pre-installed database drivers:
  mssql, postgresql, and mysql via Liquibase Package Manager (lpm).
- GitHub Actions workflow to build and publish images to GitHub Container Registry (GHCR).
- Images tagged as `latest` on push to main and with semver tags on version tags.
