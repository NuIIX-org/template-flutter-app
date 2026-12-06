# Dart Static Analysis & Formatting Guide (`DART_ANALYZER.md`)

This project uses the native Dart/Flutter static analysis toolchain governed by [`analysis_options.yaml`](analysis_options.yaml):

| Purpose | Command |
| :--- | :--- |
| Format check | `dart format --output=none --set-exit-if-changed .` |
| Static analyzer | `flutter analyze --fatal-infos --fatal-warnings` |
| Tests | `flutter test --reporter expanded` |

## Enabled Rules

- `public_member_api_docs`: requires `///` DartDoc comments on all public APIs.
- `slash_for_doc_comments`: enforces `///` instead of `/** ... */`.
- `comment_references`: verifies `[Symbol]` references in doc comments.
- `avoid_print`: forbids debug `print()` calls in production code.
- `prefer_const_constructors`: enforces `const` constructors where possible.
