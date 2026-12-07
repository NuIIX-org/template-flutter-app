# <PROJECT_NAME>

[![Flutter CI](https://github.com/NuIIX-org/template-flutter-app/actions/workflows/ci.yml/badge.svg)](https://github.com/NuIIX-org/template-flutter-app/actions/workflows/ci.yml)
[![CodeQL](https://github.com/NuIIX-org/template-flutter-app/actions/workflows/codeql.yml/badge.svg)](https://github.com/NuIIX-org/template-flutter-app/actions/workflows/codeql.yml)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)

> Cross-platform Flutter application built with Feature-First Clean Architecture, `Release Please`, `Gitleaks`, and `CodeQL`.

---

## Quick Start

```bash
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test
```

## Documentation

- [AGENTS.md](AGENTS.md) — AI assistant invariants and verification commands
- [DART_ANALYZER.md](DART_ANALYZER.md) — Dart static analysis and formatting guide
- [CODE_STYLE.md](CODE_STYLE.md) — Clean code and DartDoc (`///`) rules
- [GIT_WORKFLOW.md](GIT_WORKFLOW.md) — Branching, Conventional Commits, and PR rules
- [TESTING.md](TESTING.md) — Unit, repository, and widget testing strategy
- [docs/DESIGN_SYSTEM.md](docs/DESIGN_SYSTEM.md) — Token-driven Material 3 design system
- [docs/adr/README.md](docs/adr/README.md) — Architecture Decision Records
