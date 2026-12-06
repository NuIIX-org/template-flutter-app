# `lib/features/`

Feature-first Clean Architecture modules:

```text
lib/features/<feature_name>/
  data/         # Repositories, DTOs, local DB / API data sources
  domain/       # Pure entities, value objects, use cases, repository interfaces
  presentation/ # Controllers / state notifiers, screens, atom-level widgets
```
