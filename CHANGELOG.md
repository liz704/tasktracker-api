# Changelog

All notable changes to this project are documented in this file.
The format is based on Keep a Changelog
(https://keepachangelog.com/en/1.1.0/) and this project adheres to
Semantic Versioning (https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-12-14

### Added
- `DELETE /tasks/<id>` endpoint: returns 204, or 404 if the task does not exist (story #1)
- `?done=true` and `?done=false` filter on `GET /tasks`, with a 400 error for any other value (story #2)
- API documentation in the README (table of all routes)
- `CONTRIBUTING.md` with the GitHub Flow workflow and the Definition of Done
- Pull request template and issue template for user stories
- Automated tests for the delete and filter features

[Unreleased]: https://github.com/liz704/tasktracker-api/compare/v0.1.0...HEAD
[0.1.0]:      https://github.com/liz704/tasktracker-api/releases/tag/v0.1.0
