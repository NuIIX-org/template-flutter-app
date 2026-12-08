# GitHub Copilot Code Review Instructions

Follow [`AGENTS.md`](../AGENTS.md), [`DART_ANALYZER.md`](../DART_ANALYZER.md), [`CODE_STYLE.md`](../CODE_STYLE.md), and [`docs/DESIGN_SYSTEM.md`](../docs/DESIGN_SYSTEM.md) when reviewing Pull Requests.

## PR Review Checklist (Flutter / Dart)

1. **Clean Architecture & Layer Isolation:**
   - Reject `package:flutter` UI imports inside `domain/` layers and ensure business logic stays decoupled from storage drivers.
   - Verify local DB writes execute asynchronously inside proper transactions off the UI isolate.
2. **Design System & UI Hygiene:**
   - Flag hardcoded numeric colors (`Color(0x...)`, `Colors.*`) or raw `TextStyle` definitions inside feature widgets; require `Theme.of(context)` or `ThemeExtension` design tokens.
   - Check `const` constructors, responsive layout handling, and disposal of controllers/streams.
3. **Dart Analyzer & Documentation:**
   - Enforce `///` DartDoc comments on public APIs (`public_member_api_docs`), valid `[Symbol]` `comment_references`, and zero `print()` calls (`avoid_print`).
4. **Testing & Contracts:**
   - Require unit or widget tests in `test/` for new features and bug fixes, and `docs/adr/` updates for architectural changes.
5. **BYOK & External Provider Model Sync:**
   - Where BYOK or external providers are integrated, verify pre-load/startup logic on the device queries every configured provider, actualizes available models dynamically (no hardcoded-only catalogs), and exposes the full model list per provider for user selection.
