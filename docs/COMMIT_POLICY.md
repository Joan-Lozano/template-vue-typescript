# Commit Policy

Use this policy when the user asks to create a commit from a prompt.

## Scope
- Use this policy only after the requested changes are already implemented.
- Validate that the current changes are already registered in `CHANGELOG.md` before committing.
- If release metadata is part of the change, confirm `package.json` and `configVersion` are synchronized.
- Do not create a commit if the changelog registration is missing.

## Commit Message Rules
- Title must be written in Spanish.
- Title must be concise, imperative, and no longer than 50 characters.
- Description must be written in Spanish.
- Description should summarize what changed and why.
- Do not use a single-line commit message when the user requested title and description.

## Validation
- Read `CHANGELOG.md` and inspect the current git changes.
- Verify that the latest changelog entry covers the current implementation scope.
- Confirm version synchronization when release metadata changed.
- Stop and report the exact blocker if any check fails.

## Commit Rules
- Stage only the intended files.
- Create the commit only after validation passes.
- Report the commit hash and the final message used.
