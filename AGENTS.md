# AI Assistant Engineering Invariants (`AGENTS.md`)

## 1. Universal Rules

- Never commit directly to `main`; use `<type>/issue-<N>-<slug>` or `<type>/<slug>` branches.
- Follow Conventional Commits (`<type>(<scope>): <imperative lowercase description>`).
- Never commit `.env`, signing keystores (`*.jks`, `*.keystore`), or local DB dumps.
- Record significant architectural decisions in `docs/adr/NNNN-title.md`.
- **BYOK & External Providers (Mandatory):** Whenever external AI/API providers or BYOK (Bring Your Own Key) are used, implement automatic model synchronization during app pre-load/startup (before the interactive UI loads, and whenever keys/providers change): the device must query all integrated providers' live model-listing endpoints, actualize available models dynamically (never relying solely on hardcoded static lists), and expose the full, unfiltered list of models from each provider for user selection.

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
