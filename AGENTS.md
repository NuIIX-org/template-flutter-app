# AI Assistant Engineering Invariants (`AGENTS.md`)

## 1. Universal Rules

- Never commit directly to `main`; use `<type>/issue-<N>-<slug>` or `<type>/<slug>` branches.
- Follow Conventional Commits (`<type>(<scope>): <imperative lowercase description>`).
- Never commit `.env`, signing keystores (`*.jks`, `*.keystore`), or local DB dumps.
- Record significant architectural decisions in `docs/adr/NNNN-title.md`.

## 2. Flutter / Dart Invariants

- Enforce Feature-First Clean Architecture (`lib/core/`, `lib/features/<name>/{data,domain,presentation}`).
- Keep domain logic pure and decoupled from Flutter widgets and storage drivers.
- Never hardcode numeric colors or typography inside feature widgets; use `Theme.of(context)` or design system tokens (`docs/DESIGN_SYSTEM.md`).
- Keep local database operations asynchronous and off the UI isolate.

## 3. Mandatory Verification Gate

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos --fatal-warnings
flutter test --reporter expanded
```
