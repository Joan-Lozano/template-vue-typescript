# Versioning Policy

Use this policy when the user explicitly asks to register changes, update the changelog, bump the version, or synchronize release metadata in this repository.

## Scope
- Apply this policy only to release bookkeeping tasks.
- Do not change product code unless it is strictly necessary to register release metadata.
- Do not invent changes, validations, or tests that did not happen.
- Do not version proactively during normal development.
- Only update `package.json`, `configVersion`, `CHANGELOG.md`, and `src/hooks/useVersion.js` unless the user explicitly requests a broader release task.
- Keep historical mixed-language changelog entries untouched; normalize only new entries.
- Never modify previous changelog entries; each release record is immutable once created.
- Use the current project version as the baseline for release bookkeeping.
- If the current version starts with `0.x`, treat the project as pre-release.
- If the current version is `1.x` or higher, treat the project as post-`1.0.0`.

## Pre-release policy (`0.x.x`)
While the project has not had its first deployable build for QA/UAT/Production:
- `MAJOR` remains `0`.
- `MINOR` = new functionality, new screen, new endpoint integration, new user flow, or business rule change visible to the user.
- `PATCH` = fixes, visual adjustments, accessibility, refactors, performance optimizations, internal cleanup, tests, stories, docs, or non-user-visible technical changes.
- Move from `0.x.x` to `1.0.0` only when the first functional build is officially released for testing or production.

## Post `1.0.0`
- `MAJOR` = breaking compatibility or large platform-level redesign.
- `MINOR` = backward-compatible new functionality.
- `PATCH` = fixes or internal improvements.

## Bump Classification
- When evidence is ambiguous between `PATCH` and `MINOR`, ask the user before bumping.
- Never bump versions arbitrarily.
- Keep `package.json`, `configVersion`, and `src/hooks/useVersion.js` identical.

## Changelog Standard
All new entries in `CHANGELOG.md` must follow these rules:
- Section headings must be `Added`, `Changed`, `Fixed`, `Removed`, and `Validated`.
- Headings remain in English.
- Descriptions are written in Spanish.
- Describe functional impact, not just files touched.
- Only include sections that actually apply.
- Always include `Validated`, even if minimal.

## Section Guidance
- `Added`: new user-facing capability, workflow, screen, endpoint integration, or feature.
- `Changed`: behavior changes, UX adjustments, refactors that affect the user experience, or updates to existing flows.
- `Fixed`: bug fixes, error handling corrections, validations, or behavioral repairs.
- `Removed`: capabilities, screens, flows, or artifacts intentionally removed.
- `Validated`: the verification performed for the release entry.

## Validation Examples
Use a short validation line such as:
- `Validación manual del flujo.`
- `Sin validación adicional.`
- `Sincronización de versión en package.json, configVersion y src/hooks/useVersion.js (x.y.z).`

## Release Rules
- Prepend the new changelog entry at the beginning of `CHANGELOG.md`.
- Never append new release records after older ones.
- Keep `package.json`, `configVersion`, and `src/hooks/useVersion.js` synchronized on the same version value.
- Ask for clarification only when the release level is genuinely ambiguous.
