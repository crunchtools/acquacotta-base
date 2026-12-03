# Changelog

All notable changes to this project are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/) and this project adheres to
[Semantic Versioning](https://semver.org/).

## [Unreleased]

### Changed

- ci.yml's `gate` job gains `id-token: write`, so sdlc's scott-rules check can ask the Ashigaru Desk whether Scott approved a fenced rule change (a2271).

## [3.0.1] - 2026-12-03

### Changed

- The cosign key that signs releases comes from this repo's `cosign-signing` environment, which only the default branch and `v*.*.*` tags may use, instead of an org secret (a2198).

## [3.0.0] - 2026-12-02

### Added

- The Acquacotta base image has its own repository, moved with its history from
  crunchtools/acquacotta's `Containerfile.base` (acquacotta 6297f45bff912db67e8363fbf98a57f23e6ca436).
  It publishes `quay.io/crunchtools/acquacotta-base` as before (a2186). Its
  first release is a major one, so its version is above every acquacotta
  version the old base was tagged with.
- An image contract (`tests/image/base.expect`) and a systemd boot gate with
  httpd up, in place of the old base's `boot = "none"`.

### Removed

- Acquacotta's Python packages, its Apache config and its gunicorn unit. The
  app's image installs all three itself, so the base no longer needs a copy of
  the app's `uv.lock` and is never rebuilt for an app dependency bump.
